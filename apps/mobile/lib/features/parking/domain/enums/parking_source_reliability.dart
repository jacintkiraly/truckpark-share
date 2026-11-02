enum ParkingSourceReliability {
  officialAuthority('officialAuthority'),
  parkingOperator('parkingOperator'),
  commercialDatabase('commercialDatabase'),
  community('community'),
  researchDataset('researchDataset'),
  unknown('unknown');

  const ParkingSourceReliability(this.firestoreValue);

  final String firestoreValue;

  factory ParkingSourceReliability.fromFirestore(Object? value) {
    if (value is String) {
      return ParkingSourceReliability.values.firstWhere(
        (reliability) => reliability.firestoreValue == value,
        orElse: () => ParkingSourceReliability.unknown,
      );
    }

    return ParkingSourceReliability.unknown;
  }
}
