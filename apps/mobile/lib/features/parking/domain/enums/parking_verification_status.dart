enum ParkingVerificationStatus {
  unverified('unverified'),
  communityUpdated('communityUpdated'),
  driverConfirmed('driverConfirmed'),
  operatorConfirmed('operatorConfirmed'),
  legacyVerified('legacyVerified');

  const ParkingVerificationStatus(this.firestoreValue);

  final String firestoreValue;

  bool get isVerified =>
      this == ParkingVerificationStatus.driverConfirmed ||
      this == ParkingVerificationStatus.operatorConfirmed ||
      this == ParkingVerificationStatus.legacyVerified;

  factory ParkingVerificationStatus.fromFirestore(Object? value) {
    if (value is String) {
      return ParkingVerificationStatus.values.firstWhere(
        (status) => status.firestoreValue == value,
        orElse: () => ParkingVerificationStatus.unverified,
      );
    }

    return ParkingVerificationStatus.unverified;
  }
}
