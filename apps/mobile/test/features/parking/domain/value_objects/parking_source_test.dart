import 'package:flutter_test/flutter_test.dart';
import 'package:truckpark_share/features/parking/domain/enums/parking_source_reliability.dart';
import 'package:truckpark_share/features/parking/domain/value_objects/parking_source.dart';

void main() {
  group('ParkingSource.truckParkShareCommunity', () {
    test('creates a source with the expected community metadata', () {
      const source = ParkingSource.truckParkShareCommunity();

      expect(source.provider, 'TruckPark Share');
      expect(source.dataset, 'community');
      expect(source.datasetVersion, '1');
      expect(source.sourceType, 'community');
      expect(source.reliability, ParkingSourceReliability.community);
    });

    test('leaves external source metadata empty', () {
      const source = ParkingSource.truckParkShareCommunity();

      expect(source.sourceId, isNull);
      expect(source.sourceUpdatedAt, isNull);
      expect(source.importedAt, isNull);
      expect(source.lastFetchedAt, isNull);
      expect(source.sourceUrl, isNull);
      expect(source.license, isNull);
      expect(source.licenseUrl, isNull);
      expect(source.attribution, isNull);
    });
  });
}
