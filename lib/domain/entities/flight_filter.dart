import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:skyscribe/core/enums/enums.dart';

part 'flight_filter.freezed.dart';

@freezed
sealed class FlightFilter with _$FlightFilter {
  const factory FlightFilter({
    String? fromCode,
    String? toCode,
    DateTime? departureDate,
    CabinClass? cabin,
    double? maxPrice,
    int? maxStops,
    @Default(SortBy.price) SortBy sortBy,
  }) = _FlightFilter;
}
