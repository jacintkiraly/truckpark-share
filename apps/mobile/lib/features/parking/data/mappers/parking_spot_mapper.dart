import 'package:truckpark_share/features/parking/data/dto/parking_spot_dto.dart';
import 'package:truckpark_share/features/parking/domain/entities/parking_spot.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_facility_type.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_intensity.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_truck_confidence.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_context.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_infrastructure.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_location.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_network_context.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_services.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_source.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_truck_context.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_verification.dart';

class ParkingSpotMapper {
  const ParkingSpotMapper();

  ParkingSpot fromDto(ParkingSpotDto dto) {
    final primarySource = dto.sources.isNotEmpty
        ? dto.sources.first
        : ParkingSource(
            provider: dto.sourceProvider,
            sourceId: dto.sourceId,
            dataset: dto.sourceDataset,
            datasetVersion: dto.sourceDatasetVersion,
            sourceType: dto.sourceType,
          );

    return ParkingSpot(
      id: dto.id,
      name: dto.name,
      location: ParkingLocation(
        latitude: dto.latitude,
        longitude: dto.longitude,
      ),
      countryCode: dto.countryCode,
      facilityType: _facilityTypeFromFirestore(dto.facilityType),
      totalAreaM2: dto.totalAreaM2,
      capacityGroups: dto.capacityGroups,
      services: ParkingServices(
        toilets: dto.toilets,
        showers: dto.showers,
        restaurant: dto.restaurant,
        fuel: dto.fuel,
        security: dto.security,
        wifi: dto.wifi,
        electricity: dto.electricity,
        water: dto.water,
        cashMachine: dto.cashMachine,
        publicPhone: dto.publicPhone,
        dumpingStation: dto.dumpingStation,
        playground: dto.playground,
      ),
      infrastructure: ParkingInfrastructure(
        evFastChargingWithin1Km: dto.evFastChargingWithin1Km,
        gridSubstationWithin1Km: dto.gridSubstationWithin1Km,
      ),
      context: ParkingContext(
        landCover: dto.landCover,
        freightHub: dto.freightHub,
        freightHubWithin1Km: dto.freightHubWithin1Km,
        urbanisation: dto.urbanisation,
        urbanNodeWithin5Km: dto.urbanNodeWithin5Km,
        nearestUrbanNodeName: dto.nearestUrbanNodeName,
      ),
      networkContext: ParkingNetworkContext(
        tenTCoreWithin2Km: dto.tenTCoreWithin2Km,
        tenTCoreDistanceKm: dto.tenTCoreDistanceKm,
        tenTCoreRoadName: dto.tenTCoreRoadName,
        tenTComprehensiveWithin2Km: dto.tenTComprehensiveWithin2Km,
        tenTComprehensiveDistanceKm: dto.tenTComprehensiveDistanceKm,
        tenTComprehensiveRoadName: dto.tenTComprehensiveRoadName,
        tenTTotalDistanceKm: dto.tenTTotalDistanceKm,
      ),
      truckContext: ParkingTruckContext(
        nearbyIntensity: _intensityFromFirestore(dto.trucksNearbyIntensity),
        serviceAreaIntensity: _intensityFromFirestore(dto.trucksTotalIntensity),
      ),
      source: primarySource,
      sources: dto.sources,
      verification: ParkingVerification(
        status: dto.verificationStatus,
        verifiedAt: dto.verifiedAt,
        verifiedBy: dto.verifiedBy,
      ),
      safeAndSecureTruckParkingArea: dto.safeAndSecureTruckParkingArea,
      truckParkingConfidence: _truckParkingConfidenceFromFirestore(
        dto.truckParkingConfidence,
      ),
    );
  }

  ParkingSpotDto toDto(ParkingSpot parkingSpot) {
    final primarySource = parkingSpot.sources.first;

    return ParkingSpotDto(
      id: parkingSpot.id,
      name: parkingSpot.name,
      latitude: parkingSpot.location.latitude,
      longitude: parkingSpot.location.longitude,
      countryCode: parkingSpot.countryCode,
      facilityType: _facilityTypeToFirestore(parkingSpot.facilityType),
      totalAreaM2: parkingSpot.totalAreaM2,
      capacityGroups: parkingSpot.capacityGroups,

      toilets: parkingSpot.services.toilets,
      showers: parkingSpot.services.showers,
      restaurant: parkingSpot.services.restaurant,
      fuel: parkingSpot.services.fuel,
      security: parkingSpot.services.security,
      wifi: parkingSpot.services.wifi,
      electricity: parkingSpot.services.electricity,
      water: parkingSpot.services.water,
      cashMachine: parkingSpot.services.cashMachine,
      publicPhone: parkingSpot.services.publicPhone,
      dumpingStation: parkingSpot.services.dumpingStation,
      playground: parkingSpot.services.playground,

      evFastChargingWithin1Km:
          parkingSpot.infrastructure?.evFastChargingWithin1Km ?? false,
      gridSubstationWithin1Km:
          parkingSpot.infrastructure?.gridSubstationWithin1Km ?? false,

      landCover: parkingSpot.context?.landCover,
      freightHub: parkingSpot.context?.freightHub ?? false,
      freightHubWithin1Km: parkingSpot.context?.freightHubWithin1Km ?? false,
      urbanisation: parkingSpot.context?.urbanisation,
      urbanNodeWithin5Km: parkingSpot.context?.urbanNodeWithin5Km ?? false,
      nearestUrbanNodeName: parkingSpot.context?.nearestUrbanNodeName,

      tenTCoreWithin2Km: parkingSpot.networkContext?.tenTCoreWithin2Km ?? false,
      tenTCoreDistanceKm: parkingSpot.networkContext?.tenTCoreDistanceKm,
      tenTCoreRoadName: parkingSpot.networkContext?.tenTCoreRoadName,

      tenTComprehensiveWithin2Km:
          parkingSpot.networkContext?.tenTComprehensiveWithin2Km ?? false,
      tenTComprehensiveDistanceKm:
          parkingSpot.networkContext?.tenTComprehensiveDistanceKm,
      tenTComprehensiveRoadName:
          parkingSpot.networkContext?.tenTComprehensiveRoadName,

      tenTTotalDistanceKm: parkingSpot.networkContext?.tenTTotalDistanceKm,

      trucksNearbyIntensity: parkingSpot.truckContext?.nearbyIntensity?.name,
      trucksTotalIntensity:
          parkingSpot.truckContext?.serviceAreaIntensity?.name,

      safeAndSecureTruckParkingArea: parkingSpot.safeAndSecureTruckParkingArea,
      truckParkingConfidence: parkingSpot.truckParkingConfidence?.name,

      sourceProvider: primarySource.provider,
      sourceId: primarySource.sourceId,
      sourceDataset: primarySource.dataset,
      sourceDatasetVersion: primarySource.datasetVersion,
      sourceType: primarySource.sourceType,
      sources: parkingSpot.sources,

      verificationStatus: parkingSpot.verification.status,
      verifiedAt: parkingSpot.verification.verifiedAt,
      verifiedBy: parkingSpot.verification.verifiedBy,
    );
  }

  ParkingFacilityType _facilityTypeFromFirestore(String value) {
    switch (value) {
      case 'parking':
        return ParkingFacilityType.parking;
      case 'fueling':
        return ParkingFacilityType.fueling;
      case 'restArea':
        return ParkingFacilityType.restArea;
      case 'truckStopAndRestArea':
        return ParkingFacilityType.truckStopAndRestArea;
      case 'fuelingAndTruckStop':
        return ParkingFacilityType.fuelingAndTruckStop;
      case 'parkingAndRestArea':
        return ParkingFacilityType.parkingAndRestArea;
      default:
        return ParkingFacilityType.parking;
    }
  }

  String _facilityTypeToFirestore(ParkingFacilityType type) {
    return type.name;
  }

  ParkingIntensity? _intensityFromFirestore(String? value) {
    switch (value) {
      case 'low':
        return ParkingIntensity.low;
      case 'medium':
        return ParkingIntensity.medium;
      case 'high':
        return ParkingIntensity.high;
      default:
        return null;
    }
  }

  ParkingTruckConfidence? _truckParkingConfidenceFromFirestore(String? value) {
    switch (value) {
      case 'low':
        return ParkingTruckConfidence.low;
      case 'medium':
        return ParkingTruckConfidence.medium;
      case 'high':
        return ParkingTruckConfidence.high;
      default:
        return null;
    }
  }
}
