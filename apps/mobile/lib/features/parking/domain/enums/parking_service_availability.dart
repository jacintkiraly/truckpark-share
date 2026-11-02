enum ParkingServiceAvailability {
  available('available'),
  unavailable('unavailable'),
  unknown('unknown');

  const ParkingServiceAvailability(this.firestoreValue);

  final String firestoreValue;

  factory ParkingServiceAvailability.fromFirestore(Object? value) {
    // Backward compatibility with legacy boolean records.
    if (value is bool) {
      return value
          ? ParkingServiceAvailability.available
          : ParkingServiceAvailability.unknown;
    }

    if (value is String) {
      return ParkingServiceAvailability.values.firstWhere(
        (status) => status.firestoreValue == value,
        orElse: () => ParkingServiceAvailability.unknown,
      );
    }

    return ParkingServiceAvailability.unknown;
  }
}
