import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart' show CupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart';
import '../localization/generated/app_localizations.dart';

import 'theme.dart';
import '../localization/language_controller.dart';
import '../features/auth/screens/auth_gate.dart';

class TruckParkShareApp extends StatefulWidget {
  const TruckParkShareApp({super.key});

  static final LanguageController languageController = LanguageController();

  @override
  State<TruckParkShareApp> createState() => _TruckParkShareAppState();
}

class _TruckParkShareAppState extends State<TruckParkShareApp> {
  @override
  void initState() {
    super.initState();
    TruckParkShareApp.languageController.startUserSync();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: TruckParkShareApp.languageController,
      builder: (context, child) {
        return MaterialApp(
          onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,

          debugShowCheckedModeBanner: false,

          theme: TPSTheme.light(),

          locale: TruckParkShareApp.languageController.locale,

          localizationsDelegates: const [
            AppLocalizations.delegate,
            MalteseMaterialLocalizationsDelegate(),
            MalteseCupertinoLocalizationsDelegate(),
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],

          supportedLocales: AppLocalizations.supportedLocales,

          home: const AuthGate(),
        );
      },
    );
  }
}

class MalteseMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const MalteseMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'mt';

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    return GlobalMaterialLocalizations.delegate.load(const Locale('en'));
  }

  @override
  bool shouldReload(MalteseMaterialLocalizationsDelegate old) => false;
}

class MalteseCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const MalteseCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'mt';

  @override
  Future<CupertinoLocalizations> load(Locale locale) {
    return GlobalCupertinoLocalizations.delegate.load(const Locale('en'));
  }

  @override
  bool shouldReload(MalteseCupertinoLocalizationsDelegate old) => false;
}
