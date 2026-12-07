import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:truckpark_share/main.dart' as app;
import 'package:truckpark_share/app/app.dart';
import 'package:truckpark_share/localization/supported_languages.dart';
import 'package:truckpark_share/localization/generated/app_localizations.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'All supported languages work in the real Chrome application',
    (WidgetTester tester) async {
      await app.main();
      await tester.pumpAndSettle();

      expect(
        supportedLanguages.length,
        27,
        reason: 'Expected exactly 27 supported languages.',
      );

      final results = <String>[];

      for (final language in supportedLanguages) {
        final code = language.languageCode;

        await TruckParkShareApp.languageController.setLanguage(code);

        await tester.pump();
        await tester.pumpAndSettle();

        final scaffoldFinder = find.byType(Scaffold);

        expect(
          scaffoldFinder,
          findsWidgets,
          reason: '$code: Application screen was not found.',
        );

        final context = tester.element(scaffoldFinder.first);

        expect(
          Localizations.localeOf(context).languageCode,
          code,
          reason: '$code: Application did not switch to the requested locale.',
        );

        expect(
          AppLocalizations.of(context),
          isNotNull,
          reason: '$code: AppLocalizations is missing.',
        );

        expect(
          MaterialLocalizations.of(context),
          isNotNull,
          reason: '$code: MaterialLocalizations is missing.',
        );

        expect(
          CupertinoLocalizations.of(context),
          isNotNull,
          reason: '$code: CupertinoLocalizations is missing.',
        );

        final exception = tester.takeException();

        expect(
          exception,
          isNull,
          reason: '$code: Flutter exception occurred: $exception',
        );

        results.add(code);
        // ignore: avoid_print
        print('LANGUAGE TEST PASS: $code');
      }

      // ignore: avoid_print
      print('LANGUAGE TEST SUMMARY: ${results.length}/27 passed');
    },
    timeout: const Timeout(Duration(minutes: 5)),
  );
}
