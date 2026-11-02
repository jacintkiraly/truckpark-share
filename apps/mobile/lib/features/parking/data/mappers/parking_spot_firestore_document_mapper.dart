import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:truckpark_share/features/parking/domain/entities/parking_spot.dart';

class ParkingSpotFirestoreDocumentMapper {
  const ParkingSpotFirestoreDocumentMapper();

  Map<String, dynamic> toDocument(ParkingSpot parkingSpot) {
    final primarySource = parkingSpot.sources.first;

    return {
      'name': parkingSpot.name,
      'latitude': parkingSpot.location.latitude,
      'longitude': parkingSpot.location.longitude,
      'countryCode': parkingSpot.countryCode,
      'facilityType': parkingSpot.facilityType.name,
      'totalAreaM2': parkingSpot.totalAreaM2,
      'capacityGroups': parkingSpot.capacityGroups
          .map(
            (group) => {'spaces': group.spaces, 'categories': group.categories},
          )
          .toList(),

      'services': {
        'toilets': parkingSpot.services.toilets.firestoreValue,
        'showers': parkingSpot.services.showers.firestoreValue,
        'restaurant': parkingSpot.services.restaurant.firestoreValue,
        'fuel': parkingSpot.services.fuel.firestoreValue,
        'security': parkingSpot.services.security.firestoreValue,
        'wifi': parkingSpot.services.wifi.firestoreValue,
        'electricity': parkingSpot.services.electricity.firestoreValue,
        'water': parkingSpot.services.water.firestoreValue,
      },

      'infrastructure': {
        'evFastChargingWithin1Km':
            parkingSpot.infrastructure?.evFastChargingWithin1Km ?? false,
        'gridSubstationWithin1Km':
            parkingSpot.infrastructure?.gridSubstationWithin1Km ?? false,
      },

      'context': {
        'landCover': parkingSpot.context?.landCover,
        'freightHub': parkingSpot.context?.freightHub ?? false,
        'freightHubWithin1Km':
            parkingSpot.context?.freightHubWithin1Km ?? false,
        'urbanisation': parkingSpot.context?.urbanisation,
        'urbanNodeWithin5Km': parkingSpot.context?.urbanNodeWithin5Km ?? false,
        'nearestUrbanNodeName': parkingSpot.context?.nearestUrbanNodeName,
      },

      'networkContext': {
        'tenTCoreWithin2Km':
            parkingSpot.networkContext?.tenTCoreWithin2Km ?? false,
        'tenTCoreDistanceKm': parkingSpot.networkContext?.tenTCoreDistanceKm,
        'tenTCoreRoadName': parkingSpot.networkContext?.tenTCoreRoadName,
        'tenTComprehensiveWithin2Km':
            parkingSpot.networkContext?.tenTComprehensiveWithin2Km ?? false,
        'tenTComprehensiveDistanceKm':
            parkingSpot.networkContext?.tenTComprehensiveDistanceKm,
        'tenTComprehensiveRoadName':
            parkingSpot.networkContext?.tenTComprehensiveRoadName,
        'tenTTotalDistanceKm': parkingSpot.networkContext?.tenTTotalDistanceKm,
      },

      'truckContext': {
        'nearbyIntensity': parkingSpot.truckContext?.nearbyIntensity?.name,
        'serviceAreaIntensity':
            parkingSpot.truckContext?.serviceAreaIntensity?.name,
      },

      'safeAndSecureTruckParkingArea':
          parkingSpot.safeAndSecureTruckParkingArea,

      'truckParkingConfidence': parkingSpot.truckParkingConfidence?.name,

      'sources': parkingSpot.sources
          .map(
            (source) => {
              'provider': source.provider,
              'sourceId': source.sourceId,
              'dataset': source.dataset,
              'datasetVersion': source.datasetVersion,
              'sourceType': source.sourceType,
              'reliability': source.reliability.firestoreValue,
              'sourceUpdatedAt': source.sourceUpdatedAt == null
                  ? null
                  : Timestamp.fromDate(source.sourceUpdatedAt!),
              'importedAt': source.importedAt == null
                  ? null
                  : Timestamp.fromDate(source.importedAt!),
              'lastFetchedAt': source.lastFetchedAt == null
                  ? null
                  : Timestamp.fromDate(source.lastFetchedAt!),
              'sourceUrl': source.sourceUrl,
              'license': source.license,
              'licenseUrl': source.licenseUrl,
              'attribution': source.attribution,
            },
          )
          .toList(),

      'source': {
        'provider': primarySource.provider,
        'sourceId': primarySource.sourceId,
        'dataset': primarySource.dataset,
        'datasetVersion': primarySource.datasetVersion,
        'sourceType': primarySource.sourceType,
      },

      'verification': {
        'status': parkingSpot.verification.status.firestoreValue,
        'verified': parkingSpot.verification.verified,
        'verifiedAt': parkingSpot.verification.verifiedAt,
        'verifiedBy': parkingSpot.verification.verifiedBy,
      },
    };
  }
}
