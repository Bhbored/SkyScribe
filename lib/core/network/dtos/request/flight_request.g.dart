// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flight_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FlightSearchRequest _$FlightSearchRequestFromJson(Map<String, dynamic> json) =>
    _FlightSearchRequest(
      depIata: json['depIata'] as String?,
      arrIata: json['arrIata'] as String?,
      flightDate: json['flightDate'] as String?,
      airlineIata: json['airlineIata'] as String?,
      priceMin: (json['priceMin'] as num?)?.toDouble(),
      priceMax: (json['priceMax'] as num?)?.toDouble(),
      limit: (json['limit'] as num?)?.toInt() ?? 5,
    );

Map<String, dynamic> _$FlightSearchRequestToJson(
  _FlightSearchRequest instance,
) => <String, dynamic>{
  'depIata': instance.depIata,
  'arrIata': instance.arrIata,
  'flightDate': instance.flightDate,
  'airlineIata': instance.airlineIata,
  'priceMin': instance.priceMin,
  'priceMax': instance.priceMax,
  'limit': instance.limit,
};
