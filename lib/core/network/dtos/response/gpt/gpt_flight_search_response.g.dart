// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gpt_flight_search_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GptFlightSearchResponse _$GptFlightSearchResponseFromJson(
  Map<String, dynamic> json,
) => _GptFlightSearchResponse(
  flights:
      (json['flights'] as List<dynamic>?)
          ?.map((e) => GptFlightDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  notes: json['notes'] as String?,
);

Map<String, dynamic> _$GptFlightSearchResponseToJson(
  _GptFlightSearchResponse instance,
) => <String, dynamic>{'flights': instance.flights, 'notes': instance.notes};

_GptFlightDto _$GptFlightDtoFromJson(Map<String, dynamic> json) =>
    _GptFlightDto(
      airline: json['airline'] as String,
      flightNumber: json['flight_number'] as String,
      fromCode: json['from_code'] as String,
      fromCity: json['from_city'] as String?,
      toCode: json['to_code'] as String,
      toCity: json['to_city'] as String?,
      departureAt: json['departure_at'] as String,
      arrivalAt: json['arrival_at'] as String,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      currency: json['currency'] as String? ?? 'USD',
      stops: (json['stops'] as num?)?.toInt() ?? 0,
      cabin: json['cabin'] as String? ?? 'economy',
    );

Map<String, dynamic> _$GptFlightDtoToJson(_GptFlightDto instance) =>
    <String, dynamic>{
      'airline': instance.airline,
      'flight_number': instance.flightNumber,
      'from_code': instance.fromCode,
      'from_city': instance.fromCity,
      'to_code': instance.toCode,
      'to_city': instance.toCity,
      'departure_at': instance.departureAt,
      'arrival_at': instance.arrivalAt,
      'price': instance.price,
      'currency': instance.currency,
      'stops': instance.stops,
      'cabin': instance.cabin,
    };
