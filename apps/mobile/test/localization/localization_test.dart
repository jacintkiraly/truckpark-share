import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:truckpark_share/app/app.dart';
import 'package:truckpark_share/localization/supported_languages.dart';
import 'package:truckpark_share/localization/generated/app_localizations.dart';

void main() {
  testWidgets(
    'All supported languages provide App, Material and Cupertino localizations',
    (WidgetTester tester) async {
      expect(
        supportedLanguages.length,
        27,
        reason: 'The application should support 27 languages.',
      );

      for (final language in supportedLanguages) {
        final locale = Locale(language.languageCode);

        expect(
          AppLocalizations.supportedLocales.any(
            (supported) => supported.languageCode == language.languageCode,
          ),
          isTrue,
          reason:
              'Generated AppLocalizations does not support ${language.languageCode}.',
        );

        await tester.pumpWidget(
          MaterialApp(
            locale: locale,
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              MalteseMaterialLocalizationsDelegate(),
              MalteseCupertinoLocalizationsDelegate(),
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: Builder(
              builder: (context) {
                expect(
                  AppLocalizations.of(context),
                  isNotNull,
                  reason:
                      'AppLocalizations failed for ${language.languageCode}.',
                );

                expect(
                  MaterialLocalizations.of(context),
                  isNotNull,
                  reason:
                      'MaterialLocalizations failed for ${language.languageCode}.',
                );

                expect(
                  CupertinoLocalizations.of(context),
                  isNotNull,
                  reason:
                      'CupertinoLocalizations failed for ${language.languageCode}.',
                );

                return const SizedBox();
              },
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(
          tester.takeException(),
          isNull,
          reason:
              'A localization exception occurred for ${language.languageCode}.',
        );

        // Reset the widget tree before testing the next language.
        await tester.pumpWidget(const SizedBox());
      }
    },
  );
}
