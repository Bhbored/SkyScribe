// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'flight.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Flight _$FlightFromJson(Map<String, dynamic> json) => _Flight(
  id: json['id'] as String,
  airline: json['airline'] as String,
  flightNumber: json['flightNumber'] as String,
  fromCode: json['fromCode'] as String,
  fromCity: json['fromCity'] as String,
  toCode: json['toCode'] as String,
  toCity: json['toCity'] as String,
  departureDate: DateTime.parse(json['departureDate'] as String),
  arrivalDate: DateTime.parse(json['arrivalDate'] as String),
  price: (json['price'] as num).toDouble(),
  currency: json['currency'] as String,
  stops: (json['stops'] as num).toInt(),
  stopAirport: json['stopAirport'] as String?,
  cabin: $enumDecode(_$CabinClassEnumMap, json['cabin']),
  status: $enumDecode(_$FlightStatusEnumMap, json['status']),
  isBookmarked: json['isBookmarked'] as bool? ?? false,
);

Map<String, dynamic> _$FlightToJson(_Flight instance) => <String, dynamic>{
  'id': instance.id,
  'airline': instance.airline,
  'flightNumber': instance.flightNumber,
  'fromCode': instance.fromCode,
  'fromCity': instance.fromCity,
  'toCode': instance.toCode,
  'toCity': instance.toCity,
  'departureDate': instance.departureDate.toIso8601String(),
  'arrivalDate': instance.arrivalDate.toIso8601String(),
  'price': instance.price,
  'currency': instance.currency,
  'stops': instance.stops,
  'stopAirport': instance.stopAirport,
  'cabin': _$CabinClassEnumMap[instance.cabin]!,
  'status': _$FlightStatusEnumMap[instance.status]!,
  'isBookmarked': instance.isBookmarked,
};

const _$CabinClassEnumMap = {
  CabinClass.economy: 'economy',
  CabinClass.premium: 'premium',
  CabinClass.business: 'business',
  CabinClass.first: 'first',
};

const _$FlightStatusEnumMap = {
  FlightStatus.onTime: 'onTime',
  FlightStatus.delayed: 'delayed',
  FlightStatus.boarding: 'boarding',
  FlightStatus.departed: 'departed',
  FlightStatus.arrived: 'arrived',
  FlightStatus.cancelled: 'cancelled',
};
