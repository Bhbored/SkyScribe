import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:skyscribe/core/enums/enums.dart';
part 'flight.freezed.dart';
part 'flight.g.dart';

@freezed
sealed class Flight with _$Flight {
  const factory Flight({
    required String id,
    required String airline,
    required String flightNumber,
    required String fromCode,
    required String fromCity,
    required String toCode,
    required String toCity,
    required DateTime departureDate,
    required DateTime arrivalDate,
    required double price,
    required String currency,
    required int stops,
    String? stopAirport,
    required CabinClass cabin,
    required FlightStatus status,
    @Default(false) bool isBookmarked,
  }) = _Flight;

  factory Flight.fromJson(Map<String, dynamic> json) => _$FlightFromJson(json);
}
