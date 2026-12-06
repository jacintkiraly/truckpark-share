import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'supported_languages.dart';

class LanguageController extends ChangeNotifier {
  LanguageController();

  static const _languageKey = 'app_language';
  static const _preferencesCollection = 'user_preferences';

  Locale _locale = const Locale('en');
  StreamSubscription<User?>? _authSubscription;
  int _syncGeneration = 0;

  String get languageCode => _locale.languageCode;

  Locale get locale => _locale;

  bool _isSupported(String code) {
    return supportedLanguages.any((language) => language.languageCode == code);
  }

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    final savedLanguageCode = preferences.getString(_languageKey);

    if (savedLanguageCode == null || !_isSupported(savedLanguageCode)) {
      debugPrint('LANGUAGE STORAGE: no valid saved language; using English');
      return;
    }

    _locale = Locale(savedLanguageCode);
    debugPrint('LANGUAGE STORAGE: loaded $savedLanguageCode');
  }

  void startUserSync() {
    if (_authSubscription != null) return;

    _authSubscription = FirebaseAuth.instance.userChanges().listen(
      _syncForUser,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('LANGUAGE SYNC: authentication stream failed: $error');
      },
    );
  }

  Future<void> stopUserSync() async {
    _syncGeneration++;
    await _authSubscription?.cancel();
    _authSubscription = null;
  }

  Future<void> _syncForUser(User? user) async {
    final generation = ++_syncGeneration;
    if (user == null) return;

    try {
      final document = FirebaseFirestore.instance
          .collection(_preferencesCollection)
          .doc(user.uid);

      final snapshot = await document.get();
      if (generation != _syncGeneration) return;

      final cloudCode = snapshot.data()?['languageCode'];
      if (snapshot.exists && cloudCode is String && _isSupported(cloudCode)) {
        await _applyLocal(cloudCode, notify: true);
        debugPrint('LANGUAGE SYNC: restored $cloudCode from cloud');
        return;
      }

      // First sign-in on this account: preserve the existing local choice.
      await document.set({
        'languageCode': languageCode,
        'updatedAt': FieldValue.serverTimestamp(),
      });
      debugPrint('LANGUAGE SYNC: uploaded local choice $languageCode');
    } catch (error, stackTrace) {
      debugPrint('LANGUAGE SYNC: cloud read/write failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      // Local language selection remains available when offline or denied.
    }
  }

  Future<void> _applyLocal(String code, {required bool notify}) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_languageKey, code);

    if (_locale.languageCode != code) {
      _locale = Locale(code);
      if (notify) notifyListeners();
    }
  }

  Future<void> setLanguage(String languageCode) async {
    if (!_isSupported(languageCode)) {
      throw ArgumentError.value(
        languageCode,
        'languageCode',
        'Unsupported language',
      );
    }

    // Invalidate any cloud restore already in progress, then update the UI now.
    _syncGeneration++;
    final changed = _locale.languageCode != languageCode;
    _locale = Locale(languageCode);
    if (changed) notifyListeners();

    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_languageKey, languageCode);

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      await FirebaseFirestore.instance
          .collection(_preferencesCollection)
          .doc(user.uid)
          .set({
            'languageCode': languageCode,
            'updatedAt': FieldValue.serverTimestamp(),
          });
      debugPrint('LANGUAGE SYNC: saved $languageCode to cloud');
    } catch (error, stackTrace) {
      debugPrint('LANGUAGE SYNC: cloud save failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      // Do not undo the local choice if cloud synchronization is unavailable.
    }
  }
}
