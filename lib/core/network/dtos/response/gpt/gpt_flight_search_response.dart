import 'package:freezed_annotation/freezed_annotation.dart';

part 'gpt_flight_search_response.freezed.dart';
part 'gpt_flight_search_response.g.dart';

@freezed
sealed class GptFlightSearchResponse with _$GptFlightSearchResponse {
  const factory GptFlightSearchResponse({
    @Default([]) List<GptFlightDto> flights,
    String? notes,
  }) = _GptFlightSearchResponse;

  factory GptFlightSearchResponse.fromJson(Map<String, dynamic> json) =>
      _$GptFlightSearchResponseFromJson(json);
}

@freezed
sealed class GptFlightDto with _$GptFlightDto {
  const factory GptFlightDto({
    required String airline,
    @JsonKey(name: 'flight_number') required String flightNumber,
    @JsonKey(name: 'from_code') required String fromCode,
    @JsonKey(name: 'from_city') String? fromCity,
    @JsonKey(name: 'to_code') required String toCode,
    @JsonKey(name: 'to_city') String? toCity,
    @JsonKey(name: 'departure_at') required String departureAt,
    @JsonKey(name: 'arrival_at') required String arrivalAt,
    @Default(0) double price,
    @Default('USD') String currency,
    @Default(0) int stops,
    @Default('economy') String cabin,
  }) = _GptFlightDto;

  factory GptFlightDto.fromJson(Map<String, dynamic> json) =>
      _$GptFlightDtoFromJson(json);
}
