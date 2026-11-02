import 'package:equatable/equatable.dart';

import '../enums/parking_verification_status.dart';

class ParkingVerification extends Equatable {
  const ParkingVerification({
    ParkingVerificationStatus? status,
    bool? verified,
    this.verifiedAt,
    this.verifiedBy,
  }) : status =
           status ??
           (verified == true
               ? ParkingVerificationStatus.legacyVerified
               : ParkingVerificationStatus.unverified);

  final ParkingVerificationStatus status;
  final DateTime? verifiedAt;
  final String? verifiedBy;

  bool get verified => status.isVerified;

  @override
  List<Object?> get props => [status, verifiedAt, verifiedBy];
}
