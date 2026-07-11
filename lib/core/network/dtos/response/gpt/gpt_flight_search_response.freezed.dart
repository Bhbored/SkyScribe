// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gpt_flight_search_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GptFlightSearchResponse {

 List<GptFlightDto> get flights; String? get notes;
/// Create a copy of GptFlightSearchResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GptFlightSearchResponseCopyWith<GptFlightSearchResponse> get copyWith => _$GptFlightSearchResponseCopyWithImpl<GptFlightSearchResponse>(this as GptFlightSearchResponse, _$identity);

  /// Serializes this GptFlightSearchResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GptFlightSearchResponse&&const DeepCollectionEquality().equals(other.flights, flights)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(flights),notes);

@override
String toString() {
  return 'GptFlightSearchResponse(flights: $flights, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $GptFlightSearchResponseCopyWith<$Res>  {
  factory $GptFlightSearchResponseCopyWith(GptFlightSearchResponse value, $Res Function(GptFlightSearchResponse) _then) = _$GptFlightSearchResponseCopyWithImpl;
@useResult
$Res call({
 List<GptFlightDto> flights, String? notes
});




}
/// @nodoc
class _$GptFlightSearchResponseCopyWithImpl<$Res>
    implements $GptFlightSearchResponseCopyWith<$Res> {
  _$GptFlightSearchResponseCopyWithImpl(this._self, this._then);

  final GptFlightSearchResponse _self;
  final $Res Function(GptFlightSearchResponse) _then;

/// Create a copy of GptFlightSearchResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? flights = null,Object? notes = freezed,}) {
  return _then(_self.copyWith(
flights: null == flights ? _self.flights : flights // ignore: cast_nullable_to_non_nullable
as List<GptFlightDto>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GptFlightSearchResponse].
extension GptFlightSearchResponsePatterns on GptFlightSearchResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GptFlightSearchResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GptFlightSearchResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GptFlightSearchResponse value)  $default,){
final _that = this;
switch (_that) {
case _GptFlightSearchResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GptFlightSearchResponse value)?  $default,){
final _that = this;
switch (_that) {
case _GptFlightSearchResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<GptFlightDto> flights,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GptFlightSearchResponse() when $default != null:
return $default(_that.flights,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<GptFlightDto> flights,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _GptFlightSearchResponse():
return $default(_that.flights,_that.notes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<GptFlightDto> flights,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _GptFlightSearchResponse() when $default != null:
return $default(_that.flights,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GptFlightSearchResponse implements GptFlightSearchResponse {
  const _GptFlightSearchResponse({final  List<GptFlightDto> flights = const [], this.notes}): _flights = flights;
  factory _GptFlightSearchResponse.fromJson(Map<String, dynamic> json) => _$GptFlightSearchResponseFromJson(json);

 final  List<GptFlightDto> _flights;
@override@JsonKey() List<GptFlightDto> get flights {
  if (_flights is EqualUnmodifiableListView) return _flights;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_flights);
}

@override final  String? notes;

/// Create a copy of GptFlightSearchResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GptFlightSearchResponseCopyWith<_GptFlightSearchResponse> get copyWith => __$GptFlightSearchResponseCopyWithImpl<_GptFlightSearchResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GptFlightSearchResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GptFlightSearchResponse&&const DeepCollectionEquality().equals(other._flights, _flights)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_flights),notes);

@override
String toString() {
  return 'GptFlightSearchResponse(flights: $flights, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$GptFlightSearchResponseCopyWith<$Res> implements $GptFlightSearchResponseCopyWith<$Res> {
  factory _$GptFlightSearchResponseCopyWith(_GptFlightSearchResponse value, $Res Function(_GptFlightSearchResponse) _then) = __$GptFlightSearchResponseCopyWithImpl;
@override @useResult
$Res call({
 List<GptFlightDto> flights, String? notes
});




}
/// @nodoc
class __$GptFlightSearchResponseCopyWithImpl<$Res>
    implements _$GptFlightSearchResponseCopyWith<$Res> {
  __$GptFlightSearchResponseCopyWithImpl(this._self, this._then);

  final _GptFlightSearchResponse _self;
  final $Res Function(_GptFlightSearchResponse) _then;

/// Create a copy of GptFlightSearchResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? flights = null,Object? notes = freezed,}) {
  return _then(_GptFlightSearchResponse(
flights: null == flights ? _self._flights : flights // ignore: cast_nullable_to_non_nullable
as List<GptFlightDto>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$GptFlightDto {

 String get airline;@JsonKey(name: 'flight_number') String get flightNumber;@JsonKey(name: 'from_code') String get fromCode;@JsonKey(name: 'from_city') String? get fromCity;@JsonKey(name: 'to_code') String get toCode;@JsonKey(name: 'to_city') String? get toCity;@JsonKey(name: 'departure_at') String get departureAt;@JsonKey(name: 'arrival_at') String get arrivalAt; double get price; String get currency; int get stops; String get cabin;
/// Create a copy of GptFlightDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GptFlightDtoCopyWith<GptFlightDto> get copyWith => _$GptFlightDtoCopyWithImpl<GptFlightDto>(this as GptFlightDto, _$identity);

  /// Serializes this GptFlightDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GptFlightDto&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.fromCode, fromCode) || other.fromCode == fromCode)&&(identical(other.fromCity, fromCity) || other.fromCity == fromCity)&&(identical(other.toCode, toCode) || other.toCode == toCode)&&(identical(other.toCity, toCity) || other.toCity == toCity)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.arrivalAt, arrivalAt) || other.arrivalAt == arrivalAt)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.stops, stops) || other.stops == stops)&&(identical(other.cabin, cabin) || other.cabin == cabin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,airline,flightNumber,fromCode,fromCity,toCode,toCity,departureAt,arrivalAt,price,currency,stops,cabin);

@override
String toString() {
  return 'GptFlightDto(airline: $airline, flightNumber: $flightNumber, fromCode: $fromCode, fromCity: $fromCity, toCode: $toCode, toCity: $toCity, departureAt: $departureAt, arrivalAt: $arrivalAt, price: $price, currency: $currency, stops: $stops, cabin: $cabin)';
}


}

/// @nodoc
abstract mixin class $GptFlightDtoCopyWith<$Res>  {
  factory $GptFlightDtoCopyWith(GptFlightDto value, $Res Function(GptFlightDto) _then) = _$GptFlightDtoCopyWithImpl;
@useResult
$Res call({
 String airline,@JsonKey(name: 'flight_number') String flightNumber,@JsonKey(name: 'from_code') String fromCode,@JsonKey(name: 'from_city') String? fromCity,@JsonKey(name: 'to_code') String toCode,@JsonKey(name: 'to_city') String? toCity,@JsonKey(name: 'departure_at') String departureAt,@JsonKey(name: 'arrival_at') String arrivalAt, double price, String currency, int stops, String cabin
});




}
/// @nodoc
class _$GptFlightDtoCopyWithImpl<$Res>
    implements $GptFlightDtoCopyWith<$Res> {
  _$GptFlightDtoCopyWithImpl(this._self, this._then);

  final GptFlightDto _self;
  final $Res Function(GptFlightDto) _then;

/// Create a copy of GptFlightDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? airline = null,Object? flightNumber = null,Object? fromCode = null,Object? fromCity = freezed,Object? toCode = null,Object? toCity = freezed,Object? departureAt = null,Object? arrivalAt = null,Object? price = null,Object? currency = null,Object? stops = null,Object? cabin = null,}) {
  return _then(_self.copyWith(
airline: null == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String,fromCode: null == fromCode ? _self.fromCode : fromCode // ignore: cast_nullable_to_non_nullable
as String,fromCity: freezed == fromCity ? _self.fromCity : fromCity // ignore: cast_nullable_to_non_nullable
as String?,toCode: null == toCode ? _self.toCode : toCode // ignore: cast_nullable_to_non_nullable
as String,toCity: freezed == toCity ? _self.toCity : toCity // ignore: cast_nullable_to_non_nullable
as String?,departureAt: null == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as String,arrivalAt: null == arrivalAt ? _self.arrivalAt : arrivalAt // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as int,cabin: null == cabin ? _self.cabin : cabin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [GptFlightDto].
extension GptFlightDtoPatterns on GptFlightDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GptFlightDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GptFlightDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GptFlightDto value)  $default,){
final _that = this;
switch (_that) {
case _GptFlightDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GptFlightDto value)?  $default,){
final _that = this;
switch (_that) {
case _GptFlightDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String airline, @JsonKey(name: 'flight_number')  String flightNumber, @JsonKey(name: 'from_code')  String fromCode, @JsonKey(name: 'from_city')  String? fromCity, @JsonKey(name: 'to_code')  String toCode, @JsonKey(name: 'to_city')  String? toCity, @JsonKey(name: 'departure_at')  String departureAt, @JsonKey(name: 'arrival_at')  String arrivalAt,  double price,  String currency,  int stops,  String cabin)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GptFlightDto() when $default != null:
return $default(_that.airline,_that.flightNumber,_that.fromCode,_that.fromCity,_that.toCode,_that.toCity,_that.departureAt,_that.arrivalAt,_that.price,_that.currency,_that.stops,_that.cabin);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String airline, @JsonKey(name: 'flight_number')  String flightNumber, @JsonKey(name: 'from_code')  String fromCode, @JsonKey(name: 'from_city')  String? fromCity, @JsonKey(name: 'to_code')  String toCode, @JsonKey(name: 'to_city')  String? toCity, @JsonKey(name: 'departure_at')  String departureAt, @JsonKey(name: 'arrival_at')  String arrivalAt,  double price,  String currency,  int stops,  String cabin)  $default,) {final _that = this;
switch (_that) {
case _GptFlightDto():
return $default(_that.airline,_that.flightNumber,_that.fromCode,_that.fromCity,_that.toCode,_that.toCity,_that.departureAt,_that.arrivalAt,_that.price,_that.currency,_that.stops,_that.cabin);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String airline, @JsonKey(name: 'flight_number')  String flightNumber, @JsonKey(name: 'from_code')  String fromCode, @JsonKey(name: 'from_city')  String? fromCity, @JsonKey(name: 'to_code')  String toCode, @JsonKey(name: 'to_city')  String? toCity, @JsonKey(name: 'departure_at')  String departureAt, @JsonKey(name: 'arrival_at')  String arrivalAt,  double price,  String currency,  int stops,  String cabin)?  $default,) {final _that = this;
switch (_that) {
case _GptFlightDto() when $default != null:
return $default(_that.airline,_that.flightNumber,_that.fromCode,_that.fromCity,_that.toCode,_that.toCity,_that.departureAt,_that.arrivalAt,_that.price,_that.currency,_that.stops,_that.cabin);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GptFlightDto implements GptFlightDto {
  const _GptFlightDto({required this.airline, @JsonKey(name: 'flight_number') required this.flightNumber, @JsonKey(name: 'from_code') required this.fromCode, @JsonKey(name: 'from_city') this.fromCity, @JsonKey(name: 'to_code') required this.toCode, @JsonKey(name: 'to_city') this.toCity, @JsonKey(name: 'departure_at') required this.departureAt, @JsonKey(name: 'arrival_at') required this.arrivalAt, this.price = 0, this.currency = 'USD', this.stops = 0, this.cabin = 'economy'});
  factory _GptFlightDto.fromJson(Map<String, dynamic> json) => _$GptFlightDtoFromJson(json);

@override final  String airline;
@override@JsonKey(name: 'flight_number') final  String flightNumber;
@override@JsonKey(name: 'from_code') final  String fromCode;
@override@JsonKey(name: 'from_city') final  String? fromCity;
@override@JsonKey(name: 'to_code') final  String toCode;
@override@JsonKey(name: 'to_city') final  String? toCity;
@override@JsonKey(name: 'departure_at') final  String departureAt;
@override@JsonKey(name: 'arrival_at') final  String arrivalAt;
@override@JsonKey() final  double price;
@override@JsonKey() final  String currency;
@override@JsonKey() final  int stops;
@override@JsonKey() final  String cabin;

/// Create a copy of GptFlightDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GptFlightDtoCopyWith<_GptFlightDto> get copyWith => __$GptFlightDtoCopyWithImpl<_GptFlightDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GptFlightDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GptFlightDto&&(identical(other.airline, airline) || other.airline == airline)&&(identical(other.flightNumber, flightNumber) || other.flightNumber == flightNumber)&&(identical(other.fromCode, fromCode) || other.fromCode == fromCode)&&(identical(other.fromCity, fromCity) || other.fromCity == fromCity)&&(identical(other.toCode, toCode) || other.toCode == toCode)&&(identical(other.toCity, toCity) || other.toCity == toCity)&&(identical(other.departureAt, departureAt) || other.departureAt == departureAt)&&(identical(other.arrivalAt, arrivalAt) || other.arrivalAt == arrivalAt)&&(identical(other.price, price) || other.price == price)&&(identical(other.currency, currency) || other.currency == currency)&&(identical(other.stops, stops) || other.stops == stops)&&(identical(other.cabin, cabin) || other.cabin == cabin));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,airline,flightNumber,fromCode,fromCity,toCode,toCity,departureAt,arrivalAt,price,currency,stops,cabin);

@override
String toString() {
  return 'GptFlightDto(airline: $airline, flightNumber: $flightNumber, fromCode: $fromCode, fromCity: $fromCity, toCode: $toCode, toCity: $toCity, departureAt: $departureAt, arrivalAt: $arrivalAt, price: $price, currency: $currency, stops: $stops, cabin: $cabin)';
}


}

/// @nodoc
abstract mixin class _$GptFlightDtoCopyWith<$Res> implements $GptFlightDtoCopyWith<$Res> {
  factory _$GptFlightDtoCopyWith(_GptFlightDto value, $Res Function(_GptFlightDto) _then) = __$GptFlightDtoCopyWithImpl;
@override @useResult
$Res call({
 String airline,@JsonKey(name: 'flight_number') String flightNumber,@JsonKey(name: 'from_code') String fromCode,@JsonKey(name: 'from_city') String? fromCity,@JsonKey(name: 'to_code') String toCode,@JsonKey(name: 'to_city') String? toCity,@JsonKey(name: 'departure_at') String departureAt,@JsonKey(name: 'arrival_at') String arrivalAt, double price, String currency, int stops, String cabin
});




}
/// @nodoc
class __$GptFlightDtoCopyWithImpl<$Res>
    implements _$GptFlightDtoCopyWith<$Res> {
  __$GptFlightDtoCopyWithImpl(this._self, this._then);

  final _GptFlightDto _self;
  final $Res Function(_GptFlightDto) _then;

/// Create a copy of GptFlightDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? airline = null,Object? flightNumber = null,Object? fromCode = null,Object? fromCity = freezed,Object? toCode = null,Object? toCity = freezed,Object? departureAt = null,Object? arrivalAt = null,Object? price = null,Object? currency = null,Object? stops = null,Object? cabin = null,}) {
  return _then(_GptFlightDto(
airline: null == airline ? _self.airline : airline // ignore: cast_nullable_to_non_nullable
as String,flightNumber: null == flightNumber ? _self.flightNumber : flightNumber // ignore: cast_nullable_to_non_nullable
as String,fromCode: null == fromCode ? _self.fromCode : fromCode // ignore: cast_nullable_to_non_nullable
as String,fromCity: freezed == fromCity ? _self.fromCity : fromCity // ignore: cast_nullable_to_non_nullable
as String?,toCode: null == toCode ? _self.toCode : toCode // ignore: cast_nullable_to_non_nullable
as String,toCity: freezed == toCity ? _self.toCity : toCity // ignore: cast_nullable_to_non_nullable
as String?,departureAt: null == departureAt ? _self.departureAt : departureAt // ignore: cast_nullable_to_non_nullable
as String,arrivalAt: null == arrivalAt ? _self.arrivalAt : arrivalAt // ignore: cast_nullable_to_non_nullable
as String,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,currency: null == currency ? _self.currency : currency // ignore: cast_nullable_to_non_nullable
as String,stops: null == stops ? _self.stops : stops // ignore: cast_nullable_to_non_nullable
as int,cabin: null == cabin ? _self.cabin : cabin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
