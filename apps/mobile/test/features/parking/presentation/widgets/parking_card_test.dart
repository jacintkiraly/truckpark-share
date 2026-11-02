import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:truckpark_share/localization/generated/app_localizations.dart';
import 'package:truckpark_share/features/parking/domain/entities/parking_spot.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_facility_type.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_verification_status.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_location.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_source.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_verification.dart';
import 'package:truckpark_share/features/parking/presentation/widgets/parking_card.dart';

void main() {
  const expectedLabels = <ParkingVerificationStatus, String>{
    ParkingVerificationStatus.unverified: 'Nem ellen?rz?tt',
    ParkingVerificationStatus.communityUpdated: 'K?z?ss?g ?ltal friss?tve',
    ParkingVerificationStatus.driverConfirmed:
        'Sof?r ?ltal helysz?nen ellen?rizve',
    ParkingVerificationStatus.operatorConfirmed: '?zemeltet? ?ltal meger?s?tve',
    ParkingVerificationStatus.legacyVerified: 'Kor?bban ellen?rz?tt',
  };

  for (final entry in expectedLabels.entries) {
    testWidgets(
      'displays the Hungarian verification label for ${entry.key.name}',
      (tester) async {
        final parkingSpot = ParkingSpot(
          id: 'test-parking',
          name: 'Teszt parkol?',
          location: const ParkingLocation(latitude: 52.0, longitude: 4.0),
          countryCode: 'NL',
          facilityType: ParkingFacilityType.parking,
          source: const ParkingSource(provider: 'test'),
          verification: ParkingVerification(status: entry.key),
        );

        await tester.pumpWidget(
          MaterialApp(
            locale: const Locale('hu'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: SingleChildScrollView(
                child: ParkingCard(parkingSpot: parkingSpot),
              ),
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.text(entry.value), findsOneWidget);
      },
    );
  }
}
