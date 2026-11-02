import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:truckpark_share/features/parking/data/dto/parking_spot_dto.dart';
import 'package:truckpark_share/features/parking/data/mappers/parking_spot_firestore_document_mapper.dart';
import 'package:truckpark_share/features/parking/data/mappers/parking_spot_mapper.dart';
import 'package:truckpark_share/features/parking/domain/entities/parking_spot.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_facility_type.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_intensity.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_truck_confidence.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_context.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_infrastructure.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_location.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_network_context.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_services.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_capacity_group.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_service_availability.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_source_reliability.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_verification_status.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_source.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_truck_context.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_verification.dart';

void main() {
  const documentMapper = ParkingSpotFirestoreDocumentMapper();
  const parkingSpotMapper = ParkingSpotMapper();

  final verificationDate = DateTime.utc(2026, 9, 25, 12, 30);

  ParkingSpot createCompleteParkingSpot() {
    return ParkingSpot(
      id: 'tps_round_trip_test',
      name: '',
      location: const ParkingLocation(latitude: 52.2604, longitude: 4.687),
      countryCode: 'NL',
      facilityType: ParkingFacilityType.truckStopAndRestArea,
      totalAreaM2: 22982,
      capacityGroups: const [
        ParkingCapacityGroup(spaces: 390, categories: {'vehicleType': 'lorry'}),
        ParkingCapacityGroup(
          spaces: 12,
          categories: {'loadType2': 'refrigeratedGoods'},
        ),
        ParkingCapacityGroup(
          spaces: 0,
          categories: {'vehicleType2': 'heavyHaulageVehicle'},
        ),
      ],
      services: const ParkingServices(
        toilets: ParkingServiceAvailability.available,
        showers: ParkingServiceAvailability.available,
        restaurant: ParkingServiceAvailability.available,
        fuel: ParkingServiceAvailability.unavailable,
        security: ParkingServiceAvailability.unavailable,
        wifi: ParkingServiceAvailability.available,
        electricity: ParkingServiceAvailability.unavailable,
        water: ParkingServiceAvailability.available,
      ),
      infrastructure: const ParkingInfrastructure(
        evFastChargingWithin1Km: true,
        gridSubstationWithin1Km: false,
      ),
      context: const ParkingContext(
        landCover: 'Agricultural areas',
        freightHub: false,
        freightHubWithin1Km: false,
        urbanisation: 'city',
        urbanNodeWithin5Km: true,
        nearestUrbanNodeName: 'Hoofddorp',
      ),
      networkContext: const ParkingNetworkContext(
        tenTCoreWithin2Km: false,
        tenTCoreDistanceKm: 0.0179283647259635,
        tenTCoreRoadName: 'E019',
        tenTComprehensiveWithin2Km: false,
        tenTComprehensiveDistanceKm: 11.421419043939396,
        tenTComprehensiveRoadName: 'E999',
        tenTTotalDistanceKm: 0,
      ),
      truckContext: const ParkingTruckContext(
        nearbyIntensity: ParkingIntensity.high,
        serviceAreaIntensity: ParkingIntensity.medium,
      ),
      source: const ParkingSource(
        provider: 'Fraunhofer',
        sourceId: null,
        dataset: 'European Truck Parking Locations',
        datasetVersion: 'v04',
        sourceType: 'Mixed',
      ),
      verification: ParkingVerification(
        verified: false,
        verifiedAt: verificationDate,
        verifiedBy: null,
      ),
      safeAndSecureTruckParkingArea: true,
      truckParkingConfidence: ParkingTruckConfidence.high,
    );
  }

  test('maps a complete ParkingSpot to the expected Firestore document', () {
    final parkingSpot = createCompleteParkingSpot();

    final document = documentMapper.toDocument(parkingSpot);

    expect(document['name'], parkingSpot.name);
    expect(document['latitude'], parkingSpot.location.latitude);
    expect(document['longitude'], parkingSpot.location.longitude);
    expect(document['countryCode'], 'NL');
    expect(document['facilityType'], 'truckStopAndRestArea');
    expect(document['totalAreaM2'], 22982);
    expect(document['capacityGroups'], [
      {
        'spaces': 390,
        'categories': {'vehicleType': 'lorry'},
      },
      {
        'spaces': 12,
        'categories': {'loadType2': 'refrigeratedGoods'},
      },
      {
        'spaces': 0,
        'categories': {'vehicleType2': 'heavyHaulageVehicle'},
      },
    ]);

    expect(document['services'], {
      'toilets': "available",
      'showers': "available",
      'restaurant': "available",
      'fuel': "unavailable",
      'security': "unavailable",
      'wifi': "available",
      'electricity': "unavailable",
      'water': "available",
    });

    expect(document['infrastructure'], {
      'evFastChargingWithin1Km': true,
      'gridSubstationWithin1Km': false,
    });

    expect(document['context'], {
      'landCover': 'Agricultural areas',
      'freightHub': false,
      'freightHubWithin1Km': false,
      'urbanisation': 'city',
      'urbanNodeWithin5Km': true,
      'nearestUrbanNodeName': 'Hoofddorp',
    });

    expect(document['networkContext'], {
      'tenTCoreWithin2Km': false,
      'tenTCoreDistanceKm': 0.0179283647259635,
      'tenTCoreRoadName': 'E019',
      'tenTComprehensiveWithin2Km': false,
      'tenTComprehensiveDistanceKm': 11.421419043939396,
      'tenTComprehensiveRoadName': 'E999',
      'tenTTotalDistanceKm': 0,
    });

    expect(document['truckContext'], {
      'nearbyIntensity': 'high',
      'serviceAreaIntensity': 'medium',
    });

    expect(document['safeAndSecureTruckParkingArea'], true);
    expect(document['truckParkingConfidence'], 'high');

    expect(document['source'], {
      'provider': 'Fraunhofer',
      'sourceId': null,
      'dataset': 'European Truck Parking Locations',
      'datasetVersion': 'v04',
      'sourceType': 'Mixed',
    });

    expect(document['verification'], {
      'status': 'unverified',
      'verified': false,
      'verifiedAt': verificationDate,
      'verifiedBy': null,
    });
  });

  test('does not write live parking status fields', () {
    final parkingSpot = createCompleteParkingSpot();

    final document = documentMapper.toDocument(parkingSpot);

    expect(document.containsKey('status'), isFalse);
    expect(document.containsKey('freeSpaces'), isFalse);
    expect(document.containsKey('lastUpdated'), isFalse);
    expect(document.containsKey('updatedBy'), isFalse);
    expect(document.containsKey('confidence'), isFalse);
  });

  test(
    'Firestore document can be read back into the same ParkingSpot data',
    () {
      final original = createCompleteParkingSpot();

      final document = documentMapper.toDocument(original);

      final firestoreDocument = Map<String, dynamic>.from(document);

      final verification = Map<String, dynamic>.from(
        firestoreDocument['verification'] as Map<String, dynamic>,
      );

      verification['verifiedAt'] = Timestamp.fromDate(
        original.verification.verifiedAt!,
      );

      firestoreDocument['verification'] = verification;

      final dto = ParkingSpotDto.fromFirestore(original.id, firestoreDocument);

      final restored = parkingSpotMapper.fromDto(dto);

      expect(restored.id, original.id);
      expect(restored.name, original.name);

      expect(restored.location.latitude, original.location.latitude);
      expect(restored.location.longitude, original.location.longitude);

      expect(restored.countryCode, original.countryCode);
      expect(restored.facilityType, original.facilityType);
      expect(restored.totalAreaM2, original.totalAreaM2);
      expect(restored.capacityGroups, original.capacityGroups);

      expect(restored.services, original.services);
      expect(restored.infrastructure, original.infrastructure);
      expect(restored.context, original.context);
      expect(restored.networkContext, original.networkContext);
      expect(restored.truckContext, original.truckContext);

      expect(restored.source, original.source);
      expect(restored.verification.verified, original.verification.verified);
      expect(
        restored.verification.verifiedAt?.toUtc(),
        original.verification.verifiedAt?.toUtc(),
      );
      expect(
        restored.verification.verifiedBy,
        original.verification.verifiedBy,
      );

      expect(
        restored.safeAndSecureTruckParkingArea,
        original.safeAndSecureTruckParkingArea,
      );
      expect(restored.truckParkingConfidence, original.truckParkingConfidence);
    },
  );

  test('Fraunhofer v04 facility and confidence values survive round-trip', () {
    const originalFacility = ParkingFacilityType.fuelingAndTruckStop;
    const originalConfidence = ParkingTruckConfidence.medium;

    final original = ParkingSpot(
      id: 'tps_round_trip_enum_test',
      name: '',
      location: const ParkingLocation(
        latitude: 48.123456,
        longitude: 11.654321,
      ),
      countryCode: 'DE',
      facilityType: originalFacility,
      source: const ParkingSource(
        provider: 'Fraunhofer',
        dataset: 'European Truck Parking Locations',
        datasetVersion: 'v04',
        sourceType: 'OSM',
      ),
      verification: const ParkingVerification(verified: false),
      truckParkingConfidence: originalConfidence,
    );

    final document = documentMapper.toDocument(original);

    final dto = ParkingSpotDto.fromFirestore(original.id, document);

    final restored = parkingSpotMapper.fromDto(dto);

    expect(restored.facilityType, originalFacility);
    expect(restored.truckParkingConfidence, originalConfidence);
    expect(restored.countryCode, 'DE');
  });

  test('reads legacy boolean service values safely', () {
    final dto = ParkingSpotDto.fromFirestore('legacy_parking', {
      'latitude': 52.0,
      'longitude': 4.0,
      'services': {'toilets': true, 'showers': false},
    });

    final restored = parkingSpotMapper.fromDto(dto);

    expect(restored.services.toilets, ParkingServiceAvailability.available);
    expect(restored.services.showers, ParkingServiceAvailability.unknown);
    expect(restored.services.restaurant, ParkingServiceAvailability.unknown);
  });

  test('reads and writes multiple parking data sources', () {
    const fraunhofer = ParkingSource(
      provider: 'Fraunhofer',
      dataset: 'European Truck Parking Locations',
      datasetVersion: 'v04',
      sourceType: 'OSM',
    );

    const ndw = ParkingSource(
      provider: 'NDW',
      sourceId: 'NL-12_421',
      dataset: 'Truckparking_Parking_Table',
      sourceType: 'national',
    );

    final dto = ParkingSpotDto.fromFirestore('multi_source_parking', {
      'latitude': 51.39038,
      'longitude': 6.108905,
      'source': {
        'provider': 'Fraunhofer',
        'dataset': 'European Truck Parking Locations',
        'datasetVersion': 'v04',
        'sourceType': 'OSM',
      },
      'sources': [
        {
          'provider': 'Fraunhofer',
          'dataset': 'European Truck Parking Locations',
          'datasetVersion': 'v04',
          'sourceType': 'OSM',
        },
        {
          'provider': 'NDW',
          'sourceId': 'NL-12_421',
          'dataset': 'Truckparking_Parking_Table',
          'sourceType': 'national',
        },
      ],
    });

    final parkingSpot = parkingSpotMapper.fromDto(dto);

    expect(parkingSpot.sources, [fraunhofer, ndw]);
    expect(parkingSpot.source, fraunhofer);

    final savedDocument = documentMapper.toDocument(parkingSpot);
    final dtoDocument = parkingSpotMapper.toDto(parkingSpot).toFirestore();

    expect(dtoDocument['sources'], savedDocument['sources']);
    expect(dtoDocument['source'], savedDocument['source']);

    expect(savedDocument['sources'], [
      {
        'provider': 'Fraunhofer',
        'sourceId': null,
        'dataset': 'European Truck Parking Locations',
        'datasetVersion': 'v04',
        'sourceType': 'OSM',
        'reliability': 'unknown',
        'sourceUpdatedAt': null,
        'importedAt': null,
        'lastFetchedAt': null,
        'sourceUrl': null,
        'license': null,
        'licenseUrl': null,
        'attribution': null,
      },
      {
        'provider': 'NDW',
        'sourceId': 'NL-12_421',
        'dataset': 'Truckparking_Parking_Table',
        'datasetVersion': null,
        'sourceType': 'national',
        'reliability': 'unknown',
        'sourceUpdatedAt': null,
        'importedAt': null,
        'lastFetchedAt': null,
        'sourceUrl': null,
        'license': null,
        'licenseUrl': null,
        'attribution': null,
      },
    ]);
  });

  test('converts a legacy single source into the new sources list', () {
    final dto = ParkingSpotDto.fromFirestore('legacy_source_parking', {
      'latitude': 52.0,
      'longitude': 4.0,
      'source': {
        'provider': 'Fraunhofer',
        'dataset': 'European Truck Parking Locations',
        'datasetVersion': 'v04',
        'sourceType': 'OSM',
      },
    });

    final parkingSpot = parkingSpotMapper.fromDto(dto);

    const expectedSource = ParkingSource(
      provider: 'Fraunhofer',
      dataset: 'European Truck Parking Locations',
      datasetVersion: 'v04',
      sourceType: 'OSM',
    );

    expect(parkingSpot.sources, [expectedSource]);
    expect(parkingSpot.source, expectedSource);

    final savedDocument = documentMapper.toDocument(parkingSpot);
    final dtoDocument = parkingSpotMapper.toDto(parkingSpot).toFirestore();

    expect(dtoDocument['sources'], savedDocument['sources']);
    expect(dtoDocument['source'], savedDocument['source']);

    expect(savedDocument['sources'], [
      {
        'provider': 'Fraunhofer',
        'sourceId': null,
        'dataset': 'European Truck Parking Locations',
        'datasetVersion': 'v04',
        'sourceType': 'OSM',
        'reliability': 'unknown',
        'sourceUpdatedAt': null,
        'importedAt': null,
        'lastFetchedAt': null,
        'sourceUrl': null,
        'license': null,
        'licenseUrl': null,
        'attribution': null,
      },
    ]);
  });

  for (final status in ParkingVerificationStatus.values) {
    test('reads and writes verification status: ${status.firestoreValue}', () {
      final dto = ParkingSpotDto.fromFirestore('verification_test', {
        'latitude': 52.0,
        'longitude': 4.0,
        'verification': {
          'status': status.firestoreValue,
          'verified': status.isVerified,
        },
      });

      final parkingSpot = parkingSpotMapper.fromDto(dto);

      expect(parkingSpot.verification.status, status);
      expect(parkingSpot.verification.verified, status.isVerified);

      final savedDto = parkingSpotMapper.toDto(parkingSpot);
      final savedVerification =
          savedDto.toFirestore()['verification'] as Map<String, dynamic>;

      expect(savedVerification['status'], status.firestoreValue);
      expect(savedVerification['verified'], status.isVerified);
    });
  }

  test('maps legacy verified true to legacyVerified', () {
    final dto = ParkingSpotDto.fromFirestore('legacy_verified', {
      'latitude': 52.0,
      'longitude': 4.0,
      'verification': {'verified': true},
    });

    final parkingSpot = parkingSpotMapper.fromDto(dto);

    expect(
      parkingSpot.verification.status,
      ParkingVerificationStatus.legacyVerified,
    );
    expect(parkingSpot.verification.verified, isTrue);
  });

  test('maps legacy verified false to unverified', () {
    final dto = ParkingSpotDto.fromFirestore('legacy_unverified', {
      'latitude': 52.0,
      'longitude': 4.0,
      'verification': {'verified': false},
    });

    final parkingSpot = parkingSpotMapper.fromDto(dto);

    expect(
      parkingSpot.verification.status,
      ParkingVerificationStatus.unverified,
    );
    expect(parkingSpot.verification.verified, isFalse);
  });

  test('unknown verification status safely becomes unverified', () {
    final dto = ParkingSpotDto.fromFirestore('unknown_verification', {
      'latitude': 52.0,
      'longitude': 4.0,
      'verification': {'status': 'futureUnknownStatus'},
    });

    expect(dto.verificationStatus, ParkingVerificationStatus.unverified);
  });

  test('preserves complete metadata independently for each source', () {
    final authorityUpdatedAt = DateTime.utc(2026, 10, 15, 10, 30);
    final authorityImportedAt = DateTime.utc(2026, 10, 20, 8, 0);
    final authorityFetchedAt = DateTime.utc(2026, 11, 2, 9, 0);

    final operatorUpdatedAt = DateTime.utc(2026, 10, 28, 14, 15);
    final operatorImportedAt = DateTime.utc(2026, 10, 29, 7, 0);
    final operatorFetchedAt = DateTime.utc(2026, 11, 1, 18, 0);

    final firestoreDocument = Map<String, dynamic>.from(
      documentMapper.toDocument(createCompleteParkingSpot()),
    );

    final firstSource = <String, dynamic>{
      'provider': 'National Road Authority',
      'sourceId': 'AUTH-123',
      'dataset': 'Official Truck Parking Register',
      'datasetVersion': '2026-10',
      'sourceType': 'national',
      'reliability': 'officialAuthority',
      'sourceUpdatedAt': Timestamp.fromDate(authorityUpdatedAt),
      'importedAt': Timestamp.fromDate(authorityImportedAt),
      'lastFetchedAt': Timestamp.fromDate(authorityFetchedAt),
      'sourceUrl': 'https://authority.example/parking/AUTH-123',
      'license': 'CC BY 4.0',
      'licenseUrl': 'https://creativecommons.org/licenses/by/4.0/',
      'attribution': 'National Road Authority',
    };

    final secondSource = <String, dynamic>{
      'provider': 'Truck Stop Operator',
      'sourceId': 'OP-456',
      'dataset': 'Operator Parking Data',
      'datasetVersion': '3.2',
      'sourceType': 'operator',
      'reliability': 'parkingOperator',
      'sourceUpdatedAt': Timestamp.fromDate(operatorUpdatedAt),
      'importedAt': Timestamp.fromDate(operatorImportedAt),
      'lastFetchedAt': Timestamp.fromDate(operatorFetchedAt),
      'sourceUrl': 'https://operator.example/parking/OP-456',
      'license': 'Proprietary',
      'licenseUrl': 'https://operator.example/terms',
      'attribution': 'Truck Stop Operator',
    };

    firestoreDocument['sources'] = [firstSource, secondSource];
    firestoreDocument['source'] = firstSource;

    final dto = ParkingSpotDto.fromFirestore(
      createCompleteParkingSpot().id,
      firestoreDocument,
    );
    final restored = parkingSpotMapper.fromDto(dto);

    expect(restored.sources, hasLength(2));

    final restoredAuthority = restored.sources[0];
    expect(
      restoredAuthority.reliability,
      ParkingSourceReliability.officialAuthority,
    );
    expect(restoredAuthority.sourceUpdatedAt?.toUtc(), authorityUpdatedAt);
    expect(restoredAuthority.importedAt?.toUtc(), authorityImportedAt);
    expect(restoredAuthority.lastFetchedAt?.toUtc(), authorityFetchedAt);
    expect(restoredAuthority.sourceUrl, firstSource['sourceUrl']);
    expect(restoredAuthority.license, 'CC BY 4.0');
    expect(restoredAuthority.licenseUrl, firstSource['licenseUrl']);
    expect(restoredAuthority.attribution, 'National Road Authority');

    final restoredOperator = restored.sources[1];
    expect(
      restoredOperator.reliability,
      ParkingSourceReliability.parkingOperator,
    );
    expect(restoredOperator.sourceUpdatedAt?.toUtc(), operatorUpdatedAt);
    expect(restoredOperator.importedAt?.toUtc(), operatorImportedAt);
    expect(restoredOperator.lastFetchedAt?.toUtc(), operatorFetchedAt);
    expect(restoredOperator.sourceUrl, secondSource['sourceUrl']);
    expect(restoredOperator.license, 'Proprietary');
    expect(restoredOperator.licenseUrl, secondSource['licenseUrl']);
    expect(restoredOperator.attribution, 'Truck Stop Operator');

    final documentFromDocumentMapper = documentMapper.toDocument(restored);
    final documentFromDtoMapper = parkingSpotMapper
        .toDto(restored)
        .toFirestore();

    expect(
      documentFromDtoMapper['sources'],
      documentFromDocumentMapper['sources'],
    );
    expect(
      documentFromDtoMapper['source'],
      documentFromDocumentMapper['source'],
    );
  });
}
