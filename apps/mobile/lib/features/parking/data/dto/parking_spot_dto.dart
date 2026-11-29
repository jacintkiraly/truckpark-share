import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/enums/parking_service_availability.dart';
import '../../domain/enums/parking_verification_status.dart';
import '../../domain/value_objects/parking_capacity_group.dart';
import '../../domain/value_objects/parking_source.dart';
import '../../domain/enums/parking_source_reliability.dart';

class ParkingSpotDto {
  const ParkingSpotDto({
    required this.id,
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.countryCode,
    required this.facilityType,
    this.totalAreaM2,
    this.capacityGroups = const [],
    required this.toilets,
    required this.showers,
    required this.restaurant,
    required this.fuel,
    required this.security,
    required this.wifi,
    required this.electricity,
    required this.water,
    this.cashMachine = ParkingServiceAvailability.unknown,
    this.publicPhone = ParkingServiceAvailability.unknown,
    this.dumpingStation = ParkingServiceAvailability.unknown,
    this.playground = ParkingServiceAvailability.unknown,
    this.evFastChargingWithin1Km = false,
    this.gridSubstationWithin1Km = false,
    this.landCover,
    this.freightHub = false,
    this.freightHubWithin1Km = false,
    this.urbanisation,
    this.urbanNodeWithin5Km = false,
    this.nearestUrbanNodeName,
    this.tenTCoreWithin2Km = false,
    this.tenTCoreDistanceKm,
    this.tenTCoreRoadName,
    this.tenTComprehensiveWithin2Km = false,
    this.tenTComprehensiveDistanceKm,
    this.tenTComprehensiveRoadName,
    this.tenTTotalDistanceKm,
    this.trucksNearbyIntensity,
    this.trucksTotalIntensity,
    this.safeAndSecureTruckParkingArea,
    this.truckParkingConfidence,
    required this.sourceProvider,
    this.sourceId,
    this.sourceDataset,
    this.sourceDatasetVersion,
    this.sourceType,
    this.sources = const [],
    bool verified = false,
    ParkingVerificationStatus? verificationStatus,
    this.verifiedAt,
    this.verifiedBy,
  }) : verificationStatus =
           verificationStatus ??
           (verified
               ? ParkingVerificationStatus.legacyVerified
               : ParkingVerificationStatus.unverified);

  final String id;
  final String name;

  final double latitude;
  final double longitude;

  final String countryCode;
  final String facilityType;

  final double? totalAreaM2;
  final List<ParkingCapacityGroup> capacityGroups;

  final ParkingServiceAvailability toilets;
  final ParkingServiceAvailability showers;
  final ParkingServiceAvailability restaurant;
  final ParkingServiceAvailability fuel;
  final ParkingServiceAvailability security;
  final ParkingServiceAvailability wifi;
  final ParkingServiceAvailability electricity;
  final ParkingServiceAvailability water;
  final ParkingServiceAvailability cashMachine;
  final ParkingServiceAvailability publicPhone;
  final ParkingServiceAvailability dumpingStation;
  final ParkingServiceAvailability playground;

  final bool evFastChargingWithin1Km;
  final bool gridSubstationWithin1Km;

  final String? landCover;
  final bool freightHub;
  final bool freightHubWithin1Km;
  final String? urbanisation;
  final bool urbanNodeWithin5Km;
  final String? nearestUrbanNodeName;

  final bool tenTCoreWithin2Km;
  final double? tenTCoreDistanceKm;
  final String? tenTCoreRoadName;

  final bool tenTComprehensiveWithin2Km;
  final double? tenTComprehensiveDistanceKm;
  final String? tenTComprehensiveRoadName;

  final double? tenTTotalDistanceKm;

  final String? trucksNearbyIntensity;
  final String? trucksTotalIntensity;

  final bool? safeAndSecureTruckParkingArea;
  final String? truckParkingConfidence;

  final String sourceProvider;
  final String? sourceId;
  final String? sourceDataset;
  final String? sourceDatasetVersion;
  final String? sourceType;
  final List<ParkingSource> sources;

  final ParkingVerificationStatus verificationStatus;
  bool get verified => verificationStatus.isVerified;
  final DateTime? verifiedAt;
  final String? verifiedBy;

  factory ParkingSpotDto.fromFirestore(String id, Map<String, dynamic> json) {
    DateTime? parseSourceDate(Object? value) {
      if (value is Timestamp) return value.toDate();
      if (value is DateTime) return value;
      if (value is String) return DateTime.tryParse(value);
      return null;
    }

    final services = (json['services'] as Map<String, dynamic>?) ?? {};

    final infrastructure =
        (json['infrastructure'] as Map<String, dynamic>?) ?? {};

    final context = (json['context'] as Map<String, dynamic>?) ?? {};

    final network = (json['networkContext'] as Map<String, dynamic>?) ?? {};

    final truckContext = (json['truckContext'] as Map<String, dynamic>?) ?? {};

    final source = (json['source'] as Map<String, dynamic>?) ?? {};

    final rawSources = json['sources'] as List<dynamic>? ?? const [];
    final parsedSources = rawSources
        .whereType<Map>()
        .map((item) {
          final itemMap = Map<String, dynamic>.from(item);
          return ParkingSource(
            provider: itemMap['provider'] as String? ?? 'unknown',
            sourceId: itemMap['sourceId'] as String?,
            dataset: itemMap['dataset'] as String?,
            datasetVersion: itemMap['datasetVersion'] as String?,
            sourceType: itemMap['sourceType'] as String?,
            reliability: ParkingSourceReliability.fromFirestore(
              itemMap['reliability'],
            ),
            sourceUpdatedAt: parseSourceDate(itemMap['sourceUpdatedAt']),
            importedAt: parseSourceDate(itemMap['importedAt']),
            lastFetchedAt: parseSourceDate(itemMap['lastFetchedAt']),
            sourceUrl: itemMap['sourceUrl'] as String?,
            license: itemMap['license'] as String?,
            licenseUrl: itemMap['licenseUrl'] as String?,
            attribution: itemMap['attribution'] as String?,
          );
        })
        .toList(growable: false);

    final legacySource = ParkingSource(
      provider: source['provider'] as String? ?? 'unknown',
      sourceId: source['sourceId'] as String?,
      dataset: source['dataset'] as String?,
      datasetVersion: source['datasetVersion'] as String?,
      sourceType: source['sourceType'] as String?,
    );

    final sources = parsedSources.isNotEmpty ? parsedSources : [legacySource];

    final verification = (json['verification'] as Map<String, dynamic>?) ?? {};

    final rawCapacityGroups =
        json['capacityGroups'] as List<dynamic>? ?? const [];

    final capacityGroups = rawCapacityGroups
        .whereType<Map>()
        .map((item) {
          final group = Map<String, dynamic>.from(item);
          final rawCategories = group['categories'] as Map? ?? const {};

          return ParkingCapacityGroup(
            spaces: (group['spaces'] as num?)?.toInt(),
            categories: rawCategories.map<String, String>(
              (key, value) => MapEntry(key.toString(), value.toString()),
            ),
          );
        })
        .toList(growable: false);

    return ParkingSpotDto(
      id: id,
      name: json['name'] as String? ?? 'Unknown parking',
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      countryCode: json['countryCode'] as String? ?? 'XX',
      facilityType: json['facilityType'] as String? ?? 'parking',
      totalAreaM2: (json['totalAreaM2'] as num?)?.toDouble(),
      capacityGroups: capacityGroups,

      toilets: ParkingServiceAvailability.fromFirestore(services['toilets']),
      showers: ParkingServiceAvailability.fromFirestore(services['showers']),
      restaurant: ParkingServiceAvailability.fromFirestore(
        services['restaurant'],
      ),
      fuel: ParkingServiceAvailability.fromFirestore(services['fuel']),
      security: ParkingServiceAvailability.fromFirestore(services['security']),
      wifi: ParkingServiceAvailability.fromFirestore(services['wifi']),
      electricity: ParkingServiceAvailability.fromFirestore(
        services['electricity'],
      ),
      water: ParkingServiceAvailability.fromFirestore(services['water']),
      cashMachine: ParkingServiceAvailability.fromFirestore(
        services['cashMachine'],
      ),
      publicPhone: ParkingServiceAvailability.fromFirestore(
        services['publicPhone'],
      ),
      dumpingStation: ParkingServiceAvailability.fromFirestore(
        services['dumpingStation'],
      ),
      playground: ParkingServiceAvailability.fromFirestore(
        services['playground'],
      ),

      evFastChargingWithin1Km:
          infrastructure['evFastChargingWithin1Km'] as bool? ?? false,
      gridSubstationWithin1Km:
          infrastructure['gridSubstationWithin1Km'] as bool? ?? false,

      landCover: context['landCover'] as String?,
      freightHub: context['freightHub'] as bool? ?? false,
      freightHubWithin1Km: context['freightHubWithin1Km'] as bool? ?? false,
      urbanisation: context['urbanisation'] as String?,
      urbanNodeWithin5Km: context['urbanNodeWithin5Km'] as bool? ?? false,
      nearestUrbanNodeName: context['nearestUrbanNodeName'] as String?,

      tenTCoreWithin2Km: network['tenTCoreWithin2Km'] as bool? ?? false,
      tenTCoreDistanceKm: (network['tenTCoreDistanceKm'] as num?)?.toDouble(),
      tenTCoreRoadName: network['tenTCoreRoadName'] as String?,

      tenTComprehensiveWithin2Km:
          network['tenTComprehensiveWithin2Km'] as bool? ?? false,
      tenTComprehensiveDistanceKm:
          (network['tenTComprehensiveDistanceKm'] as num?)?.toDouble(),
      tenTComprehensiveRoadName:
          network['tenTComprehensiveRoadName'] as String?,

      tenTTotalDistanceKm: (network['tenTTotalDistanceKm'] as num?)?.toDouble(),

      trucksNearbyIntensity: truckContext['nearbyIntensity'] as String?,
      trucksTotalIntensity: truckContext['serviceAreaIntensity'] as String?,

      safeAndSecureTruckParkingArea:
          json['safeAndSecureTruckParkingArea'] as bool?,
      truckParkingConfidence: json['truckParkingConfidence'] as String?,

      sourceProvider: source['provider'] as String? ?? 'unknown',
      sourceId: source['sourceId'] as String?,
      sourceDataset: source['dataset'] as String?,
      sourceDatasetVersion: source['datasetVersion'] as String?,
      sourceType: source['sourceType'] as String?,
      sources: sources,

      verificationStatus: verification['status'] == null
          ? ((verification['verified'] as bool? ?? false)
                ? ParkingVerificationStatus.legacyVerified
                : ParkingVerificationStatus.unverified)
          : ParkingVerificationStatus.fromFirestore(verification['status']),
      verifiedAt: parseSourceDate(verification['verifiedAt']),
      verifiedBy: verification['verifiedBy'] as String?,
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'latitude': latitude,
      'longitude': longitude,
      'countryCode': countryCode,
      'facilityType': facilityType,
      'totalAreaM2': totalAreaM2,
      'capacityGroups': capacityGroups
          .map(
            (group) => {'spaces': group.spaces, 'categories': group.categories},
          )
          .toList(),

      'services': {
        'toilets': toilets.firestoreValue,
        'showers': showers.firestoreValue,
        'restaurant': restaurant.firestoreValue,
        'fuel': fuel.firestoreValue,
        'security': security.firestoreValue,
        'wifi': wifi.firestoreValue,
        'electricity': electricity.firestoreValue,
        'water': water.firestoreValue,
        'cashMachine': cashMachine.firestoreValue,
        'publicPhone': publicPhone.firestoreValue,
        'dumpingStation': dumpingStation.firestoreValue,
        'playground': playground.firestoreValue,
      },

      'infrastructure': {
        'evFastChargingWithin1Km': evFastChargingWithin1Km,
        'gridSubstationWithin1Km': gridSubstationWithin1Km,
      },

      'context': {
        'landCover': landCover,
        'freightHub': freightHub,
        'freightHubWithin1Km': freightHubWithin1Km,
        'urbanisation': urbanisation,
        'urbanNodeWithin5Km': urbanNodeWithin5Km,
        'nearestUrbanNodeName': nearestUrbanNodeName,
      },

      'networkContext': {
        'tenTCoreWithin2Km': tenTCoreWithin2Km,
        'tenTCoreDistanceKm': tenTCoreDistanceKm,
        'tenTCoreRoadName': tenTCoreRoadName,
        'tenTComprehensiveWithin2Km': tenTComprehensiveWithin2Km,
        'tenTComprehensiveDistanceKm': tenTComprehensiveDistanceKm,
        'tenTComprehensiveRoadName': tenTComprehensiveRoadName,
        'tenTTotalDistanceKm': tenTTotalDistanceKm,
      },

      'truckContext': {
        'nearbyIntensity': trucksNearbyIntensity,
        'serviceAreaIntensity': trucksTotalIntensity,
      },

      'safeAndSecureTruckParkingArea': safeAndSecureTruckParkingArea,
      'truckParkingConfidence': truckParkingConfidence,

      'sources': sources
          .map(
            (item) => {
              'provider': item.provider,
              'sourceId': item.sourceId,
              'dataset': item.dataset,
              'datasetVersion': item.datasetVersion,
              'sourceType': item.sourceType,
              'reliability': item.reliability.firestoreValue,
              'sourceUpdatedAt': item.sourceUpdatedAt == null
                  ? null
                  : Timestamp.fromDate(item.sourceUpdatedAt!),
              'importedAt': item.importedAt == null
                  ? null
                  : Timestamp.fromDate(item.importedAt!),
              'lastFetchedAt': item.lastFetchedAt == null
                  ? null
                  : Timestamp.fromDate(item.lastFetchedAt!),
              'sourceUrl': item.sourceUrl,
              'license': item.license,
              'licenseUrl': item.licenseUrl,
              'attribution': item.attribution,
            },
          )
          .toList(),

      'source': {
        'provider': sourceProvider,
        'sourceId': sourceId,
        'dataset': sourceDataset,
        'datasetVersion': sourceDatasetVersion,
        'sourceType': sourceType,
      },

      'verification': {
        'status': verificationStatus.firestoreValue,
        'verified': verified,
        'verifiedAt': verifiedAt == null
            ? null
            : Timestamp.fromDate(verifiedAt!),
        'verifiedBy': verifiedBy,
      },
    };
  }
}
