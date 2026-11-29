import 'package:equatable/equatable.dart';

import '../enums/parking_service_availability.dart';

class ParkingServices extends Equatable {
  const ParkingServices({
    this.toilets = ParkingServiceAvailability.unknown,
    this.showers = ParkingServiceAvailability.unknown,
    this.restaurant = ParkingServiceAvailability.unknown,
    this.fuel = ParkingServiceAvailability.unknown,
    this.security = ParkingServiceAvailability.unknown,
    this.wifi = ParkingServiceAvailability.unknown,
    this.electricity = ParkingServiceAvailability.unknown,
    this.water = ParkingServiceAvailability.unknown,
    this.cashMachine = ParkingServiceAvailability.unknown,
    this.publicPhone = ParkingServiceAvailability.unknown,
    this.dumpingStation = ParkingServiceAvailability.unknown,
    this.playground = ParkingServiceAvailability.unknown,
  });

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

  @override
  List<Object> get props => [
    toilets,
    showers,
    restaurant,
    fuel,
    security,
    wifi,
    electricity,
    water,
    cashMachine,
    publicPhone,
    dumpingStation,
    playground,
  ];
}
