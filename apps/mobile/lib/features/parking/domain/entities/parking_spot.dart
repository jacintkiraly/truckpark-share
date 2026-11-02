import 'package:equatable/equatable.dart';

import '../enums/parking_facility_type.dart';
import '../enums/parking_truck_confidence.dart';
import '../value_objects/parking_context.dart';
import '../value_objects/parking_capacity_group.dart';
import '../value_objects/parking_infrastructure.dart';
import '../value_objects/parking_location.dart';
import '../value_objects/parking_network_context.dart';
import '../value_objects/parking_services.dart';
import '../value_objects/parking_source.dart';
import '../value_objects/parking_truck_context.dart';
import '../value_objects/parking_verification.dart';

class ParkingSpot extends Equatable {
  const ParkingSpot({
    required this.id,
    required this.name,
    required this.location,
    required this.countryCode,
    required this.facilityType,
    this.totalAreaM2,
    this.capacityGroups = const [],
    this.services = const ParkingServices(),
    this.infrastructure,
    this.context,
    this.networkContext,
    this.truckContext,
    required this.source,
    this._sources = const [],
    required this.verification,
    this.safeAndSecureTruckParkingArea,
    this.truckParkingConfidence,
  });

  final String id;
  final String name;
  final ParkingLocation location;
  final String countryCode;
  final ParkingFacilityType facilityType;

  final double? totalAreaM2;
  final List<ParkingCapacityGroup> capacityGroups;

  final ParkingServices services;
  final ParkingInfrastructure? infrastructure;
  final ParkingContext? context;
  final ParkingNetworkContext? networkContext;
  final ParkingTruckContext? truckContext;

  final ParkingSource source;
  final List<ParkingSource> _sources;

  List<ParkingSource> get sources => _sources.isEmpty ? [source] : _sources;
  final ParkingVerification verification;

  final bool? safeAndSecureTruckParkingArea;
  final ParkingTruckConfidence? truckParkingConfidence;

  @override
  List<Object?> get props => [
    id,
    name,
    location,
    countryCode,
    facilityType,
    totalAreaM2,
    capacityGroups,
    services,
    infrastructure,
    context,
    networkContext,
    truckContext,
    sources,
    verification,
    safeAndSecureTruckParkingArea,
    truckParkingConfidence,
  ];
}
