import 'package:equatable/equatable.dart';

class ParkingCapacityGroup extends Equatable {
  const ParkingCapacityGroup({this.spaces, this.categories = const {}});

  /// Number of spaces in this specific capacity category.
  /// Null means that the capacity is unknown.
  final int? spaces;

  /// Original capacity category identifiers and values.
  /// Example: {'vehicleType': 'lorry'}.
  final Map<String, String> categories;

  @override
  List<Object?> get props => [spaces, categories];
}
