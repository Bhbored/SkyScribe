// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flight.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Flight {

 String get id; String get airline; String get flightNumber; String get fromCode; String get fromCity; String get toCode; String get toCity; DateTime get departureDate; DateTime get arrivalDate; double get price; String get currency; int get stops; String? get stopAirport; CabinClass get cabin; FlightStatus get status; bool get isBookmarked;
/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightCopyWith<Flight> get copyWith => _$FlightCopyWithImpl<Flight>(this as Flight, _$identity);

  /// Serializes this Flight to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Flight&&(identical(other.id, id) || other.id == id)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.fromCode, fromCode) || other.fromCode == fromCode)&&(identical(other.fromCity, fromCity) || other.fromCity == fromCity)&&(identical(other.toCode, toCode) || other.toCode == toCode)&&(identical(other.toCity, toCity) || other.toCity == toCity)&&(identical(other.departureDate, departureDate) || other.departureDate == departureDate)&&(identical(other.arrivalDate, arrivalDate) || other.arrivalDate == arrivalDate)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.stops, stops) || other.stops == stops)&&(identical(other.stopAirport, stopAirport) || other.stopAirport == stopAirport)&&(identical(other.cabin, cabin) || other.cabin == cabin)&&(identical(other.status, status) || other.status == status)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,airline,flightNumber,fromCode,fromCity,toCode,toCity,departureDate,arrivalDate,price,currency,stops,stopAirport,cabin,status,isBookmarked);

@override
String toString() {
  return 'Flight(id: $id, airline: $airline, flightNumber: $flightNumber, fromCode: $fromCode, fromCity: $fromCity, toCode: $toCode, toCity: $toCity, departureDate: $departureDate, arrivalDate: $arrivalDate, price: $price, currency: $currency, stops: $stops, stopAirport: $stopAirport, cabin: $cabin, status: $status, isBookmarked: $isBookmarked)';
}


}

/// @nodoc
abstract mixin class $FlightCopyWith<$Res>  {
  factory $FlightCopyWith(Flight value, $Res Function(Flight) _then) = _$FlightCopyWithImpl;
@useResult
$Res call({
 String id, String airline, String flightNumber, String fromCode, String fromCity, String toCode, String toCity, DateTime departureDate, DateTime arrivalDate, double price, String currency, int stops, String? stopAirport, CabinClass cabin, FlightStatus status, bool isBookmarked
});




}
/// @nodoc
class _$FlightCopyWithImpl<$Res>
    implements $FlightCopyWith<$Res> {
  _$FlightCopyWithImpl(this._self, this._then);

  final Flight _self;
  final $Res Function(Flight) _then;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? airline = null,Object? flightNumber = null,Object? fromCode = null,Object? fromCity = null,Object? toCode = null,Object? toCity = null,Object? departureDate = null,Object? arrivalDate = null,Object? price = null,Object? currency = null,Object? stops = null,Object? stopAirport = freezed,Object? cabin = null,Object? status = null,Object? isBookmarked = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,airline: null == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String,fromCode: null == fromCode ? _self.fromCode : fromCode // ignore: cast_nullable_to_non_nullable
as String,fromCity: null == fromCity ? _self.fromCity : fromCity // ignore: cast_nullable_to_non_nullable
as String,toCode: null == toCode ? _self.toCode : toCode // ignore: cast_nullable_to_non_nullable
as String,toCity: null == toCity ? _self.toCity : toCity // ignore: cast_nullable_to_non_nullable
as String,departureDate: null == departureDate ? _self.departureDate : departureDate // ignore: cast_nullable_to_non_nullable
as DateTime,arrivalDate: null == arrivalDate ? _self.arrivalDate : arrivalDate // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as int,stopAirport: freezed == stopAirport ? _self.stopAirport : stopAirport // ignore: cast_nullable_to_non_nullable
as String?,cabin: null == cabin ? _self.cabin : cabin // ignore: cast_nullable_to_non_nullable
as CabinClass,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FlightStatus,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Flight].
extension FlightPatterns on Flight {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Flight value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Flight value)  $default,){
final _that = this;
switch (_that) {
case _Flight():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Flight value)?  $default,){
final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String airline,  String flightNumber,  String fromCode,  String fromCity,  String toCode,  String toCity,  DateTime departureDate,  DateTime arrivalDate,  double price,  String currency,  int stops,  String? stopAirport,  CabinClass cabin,  FlightStatus status,  bool isBookmarked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that.id,_that.airline,_that.flightNumber,_that.fromCode,_that.fromCity,_that.toCode,_that.toCity,_that.departureDate,_that.arrivalDate,_that.price,_that.currency,_that.stops,_that.stopAirport,_that.cabin,_that.status,_that.isBookmarked);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String airline,  String flightNumber,  String fromCode,  String fromCity,  String toCode,  String toCity,  DateTime departureDate,  DateTime arrivalDate,  double price,  String currency,  int stops,  String? stopAirport,  CabinClass cabin,  FlightStatus status,  bool isBookmarked)  $default,) {final _that = this;
switch (_that) {
case _Flight():
return $default(_that.id,_that.airline,_that.flightNumber,_that.fromCode,_that.fromCity,_that.toCode,_that.toCity,_that.departureDate,_that.arrivalDate,_that.price,_that.currency,_that.stops,_that.stopAirport,_that.cabin,_that.status,_that.isBookmarked);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String airline,  String flightNumber,  String fromCode,  String fromCity,  String toCode,  String toCity,  DateTime departureDate,  DateTime arrivalDate,  double price,  String currency,  int stops,  String? stopAirport,  CabinClass cabin,  FlightStatus status,  bool isBookmarked)?  $default,) {final _that = this;
switch (_that) {
case _Flight() when $default != null:
return $default(_that.id,_that.airline,_that.flightNumber,_that.fromCode,_that.fromCity,_that.toCode,_that.toCity,_that.departureDate,_that.arrivalDate,_that.price,_that.currency,_that.stops,_that.stopAirport,_that.cabin,_that.status,_that.isBookmarked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Flight implements Flight {
  const _Flight({required this.id, required this.airline, required this.flightNumber, required this.fromCode, required this.fromCity, required this.toCode, required this.toCity, required this.departureDate, required this.arrivalDate, required this.price, required this.currency, required this.stops, this.stopAirport, required this.cabin, required this.status, this.isBookmarked = false});
  factory _Flight.fromJson(Map<String, dynamic> json) => _$FlightFromJson(json);

@override final  String id;
@override final  String airline;
@override final  String flightNumber;
@override final  String fromCode;
@override final  String fromCity;
@override final  String toCode;
@override final  String toCity;
@override final  DateTime departureDate;
@override final  DateTime arrivalDate;
@override final  double price;
@override final  String currency;
@override final  int stops;
@override final  String? stopAirport;
@override final  CabinClass cabin;
@override final  FlightStatus status;
@override@JsonKey() final  bool isBookmarked;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightCopyWith<_Flight> get copyWith => __$FlightCopyWithImpl<_Flight>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Flight&&(identical(other.id, id) || other.id == id)&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.fromCode, fromCode) || other.fromCode == fromCode)&&(identical(other.fromCity, fromCity) || other.fromCity == fromCity)&&(identical(other.toCode, toCode) || other.toCode == toCode)&&(identical(other.toCity, toCity) || other.toCity == toCity)&&(identical(other.departureDate, departureDate) || other.departureDate == departureDate)&&(identical(other.arrivalDate, arrivalDate) || other.arrivalDate == arrivalDate)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.stops, stops) || other.stops == stops)&&(identical(other.stopAirport, stopAirport) || other.stopAirport == stopAirport)&&(identical(other.cabin, cabin) || other.cabin == cabin)&&(identical(other.status, status) || other.status == status)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,airline,flightNumber,fromCode,fromCity,toCode,toCity,departureDate,arrivalDate,price,currency,stops,stopAirport,cabin,status,isBookmarked);

@override
String toString() {
  return 'Flight(id: $id, airline: $airline, flightNumber: $flightNumber, fromCode: $fromCode, fromCity: $fromCity, toCode: $toCode, toCity: $toCity, departureDate: $departureDate, arrivalDate: $arrivalDate, price: $price, currency: $currency, stops: $stops, stopAirport: $stopAirport, cabin: $cabin, status: $status, isBookmarked: $isBookmarked)';
}


}

/// @nodoc
abstract mixin class _$FlightCopyWith<$Res> implements $FlightCopyWith<$Res> {
  factory _$FlightCopyWith(_Flight value, $Res Function(_Flight) _then) = __$FlightCopyWithImpl;
@override @useResult
$Res call({
 String id, String airline, String flightNumber, String fromCode, String fromCity, String toCode, String toCity, DateTime departureDate, DateTime arrivalDate, double price, String currency, int stops, String? stopAirport, CabinClass cabin, FlightStatus status, bool isBookmarked
});




}
/// @nodoc
class __$FlightCopyWithImpl<$Res>
    implements _$FlightCopyWith<$Res> {
  __$FlightCopyWithImpl(this._self, this._then);

  final _Flight _self;
  final $Res Function(_Flight) _then;

/// Create a copy of Flight
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? airline = null,Object? flightNumber = null,Object? fromCode = null,Object? fromCity = null,Object? toCode = null,Object? toCity = null,Object? departureDate = null,Object? arrivalDate = null,Object? price = null,Object? currency = null,Object? stops = null,Object? stopAirport = freezed,Object? cabin = null,Object? status = null,Object? isBookmarked = null,}) {
  return _then(_Flight(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,airline: null == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String,fromCode: null == fromCode ? _self.fromCode : fromCode // ignore: cast_nullable_to_non_nullable
as String,fromCity: null == fromCity ? _self.fromCity : fromCity // ignore: cast_nullable_to_non_nullable
as String,toCode: null == toCode ? _self.toCode : toCode // ignore: cast_nullable_to_non_nullable
as String,toCity: null == toCity ? _self.toCity : toCity // ignore: cast_nullable_to_non_nullable
as String,departureDate: null == departureDate ? _self.departureDate : departureDate // ignore: cast_nullable_to_non_nullable
as DateTime,arrivalDate: null == arrivalDate ? _self.arrivalDate : arrivalDate // ignore: cast_nullable_to_non_nullable
as DateTime,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as int,stopAirport: freezed == stopAirport ? _self.stopAirport : stopAirport // ignore: cast_nullable_to_non_nullable
as String?,cabin: null == cabin ? _self.cabin : cabin // ignore: cast_nullable_to_non_nullable
as CabinClass,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as FlightStatus,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
