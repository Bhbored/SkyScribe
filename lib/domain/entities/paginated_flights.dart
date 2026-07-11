import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:skyscribe/domain/entities/flight.dart';

part 'paginated_flights.freezed.dart';

@freezed
sealed class PaginatedFlights with _$PaginatedFlights {
  const factory PaginatedFlights({
    required List<Flight> items,
    required int limit,
    required int offset,
    required int count,
    required int total,
    @Default(false) bool hasMoreResults,
    String? notes,
  }) = _PaginatedFlights;

  const PaginatedFlights._();

  factory PaginatedFlights.empty() => const PaginatedFlights(
        items: [],
        limit: 10,
        offset: 0,
        count: 0,
        total: 0,
      );

  bool get hasMore => hasMoreResults;
}
