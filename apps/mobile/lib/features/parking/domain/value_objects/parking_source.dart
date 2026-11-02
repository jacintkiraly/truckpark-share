import 'package:equatable/equatable.dart';

import '../enums/parking_source_reliability.dart';

class ParkingSource extends Equatable {
  const ParkingSource({
    required this.provider,
    this.sourceId,
    this.dataset,
    this.datasetVersion,
    this.sourceType,
    this.reliability = ParkingSourceReliability.unknown,
    this.sourceUpdatedAt,
    this.importedAt,
    this.lastFetchedAt,
    this.sourceUrl,
    this.license,
    this.licenseUrl,
    this.attribution,
  });

  const ParkingSource.truckParkShareCommunity()
    : this(
        provider: 'TruckPark Share',
        dataset: 'community',
        datasetVersion: '1',
        sourceType: 'community',
        reliability: ParkingSourceReliability.community,
      );

  final String provider;
  final String? sourceId;
  final String? dataset;
  final String? datasetVersion;
  final String? sourceType;

  final ParkingSourceReliability reliability;

  final DateTime? sourceUpdatedAt;
  final DateTime? importedAt;
  final DateTime? lastFetchedAt;

  final String? sourceUrl;
  final String? license;
  final String? licenseUrl;
  final String? attribution;

  @override
  List<Object?> get props => [
    provider,
    sourceId,
    dataset,
    datasetVersion,
    sourceType,
    reliability,
    sourceUpdatedAt,
    importedAt,
    lastFetchedAt,
    sourceUrl,
    license,
    licenseUrl,
    attribution,
  ];
}
