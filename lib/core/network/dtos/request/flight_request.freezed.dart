// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flight_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlightSearchRequest {

 String? get depIata; String? get arrIata; String? get flightDate; String? get airlineIata; double? get priceMin; double? get priceMax; int get limit;
/// Create a copy of FlightSearchRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightSearchRequestCopyWith<FlightSearchRequest> get copyWith => _$FlightSearchRequestCopyWithImpl<FlightSearchRequest>(this as FlightSearchRequest, _$identity);

  /// Serializes this FlightSearchRequest to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightSearchRequest&&(identical(other.depIata, depIata) || other.depIata == depIata)&&(identical(other.arrIata, arrIata) || other.arrIata == arrIata)&&(identical(other.flightDate, flightDate) || other.flightDate == flightDate)&&(identical(other.airlineIata, airlineIata) || other.airlineIata == airlineIata)&&(identical(other.priceMin, priceMin) || other.priceMin == priceMin)&&(identical(other.priceMax, priceMax) || other.priceMax == priceMax)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,depIata,arrIata,flightDate,airlineIata,priceMin,priceMax,limit);

@override
String toString() {
  return 'FlightSearchRequest(depIata: $depIata, arrIata: $arrIata, flightDate: $flightDate, airlineIata: $airlineIata, priceMin: $priceMin, priceMax: $priceMax, limit: $limit)';
}


}

/// @nodoc
abstract mixin class $FlightSearchRequestCopyWith<$Res>  {
  factory $FlightSearchRequestCopyWith(FlightSearchRequest value, $Res Function(FlightSearchRequest) _then) = _$FlightSearchRequestCopyWithImpl;
@useResult
$Res call({
 String? depIata, String? arrIata, String? flightDate, String? airlineIata, double? priceMin, double? priceMax, int limit
});




}
/// @nodoc
class _$FlightSearchRequestCopyWithImpl<$Res>
    implements $FlightSearchRequestCopyWith<$Res> {
  _$FlightSearchRequestCopyWithImpl(this._self, this._then);

  final FlightSearchRequest _self;
  final $Res Function(FlightSearchRequest) _then;

/// Create a copy of FlightSearchRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? depIata = freezed,Object? arrIata = freezed,Object? flightDate = freezed,Object? airlineIata = freezed,Object? priceMin = freezed,Object? priceMax = freezed,Object? limit = null,}) {
  return _then(_self.copyWith(
depIata: freezed == depIata ? _self.depIata : depIata // ignore: cast_nullable_to_non_nullable
as String?,arrIata: freezed == arrIata ? _self.arrIata : arrIata // ignore: cast_nullable_to_non_nullable
as String?,flightDate: freezed == flightDate ? _self.flightDate : flightDate // ignore: cast_nullable_to_non_nullable
as String?,airlineIata: freezed == airlineIata ? _self.airlineIata : airlineIata // ignore: cast_nullable_to_non_nullable
as String?,priceMin: freezed == priceMin ? _self.priceMin : priceMin // ignore: cast_nullable_to_non_nullable
as double?,priceMax: freezed == priceMax ? _self.priceMax : priceMax // ignore: cast_nullable_to_non_nullable
as double?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightSearchRequest].
extension FlightSearchRequestPatterns on FlightSearchRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightSearchRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightSearchRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightSearchRequest value)  $default,){
final _that = this;
switch (_that) {
case _FlightSearchRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightSearchRequest value)?  $default,){
final _that = this;
switch (_that) {
case _FlightSearchRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? depIata,  String? arrIata,  String? flightDate,  String? airlineIata,  double? priceMin,  double? priceMax,  int limit)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightSearchRequest() when $default != null:
return $default(_that.depIata,_that.arrIata,_that.flightDate,_that.airlineIata,_that.priceMin,_that.priceMax,_that.limit);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? depIata,  String? arrIata,  String? flightDate,  String? airlineIata,  double? priceMin,  double? priceMax,  int limit)  $default,) {final _that = this;
switch (_that) {
case _FlightSearchRequest():
return $default(_that.depIata,_that.arrIata,_that.flightDate,_that.airlineIata,_that.priceMin,_that.priceMax,_that.limit);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? depIata,  String? arrIata,  String? flightDate,  String? airlineIata,  double? priceMin,  double? priceMax,  int limit)?  $default,) {final _that = this;
switch (_that) {
case _FlightSearchRequest() when $default != null:
return $default(_that.depIata,_that.arrIata,_that.flightDate,_that.airlineIata,_that.priceMin,_that.priceMax,_that.limit);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlightSearchRequest extends FlightSearchRequest {
  const _FlightSearchRequest({this.depIata, this.arrIata, this.flightDate, this.airlineIata, this.priceMin, this.priceMax, this.limit = 5}): super._();
  factory _FlightSearchRequest.fromJson(Map<String, dynamic> json) => _$FlightSearchRequestFromJson(json);

@override final  String? depIata;
@override final  String? arrIata;
@override final  String? flightDate;
@override final  String? airlineIata;
@override final  double? priceMin;
@override final  double? priceMax;
@override@JsonKey() final  int limit;

/// Create a copy of FlightSearchRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightSearchRequestCopyWith<_FlightSearchRequest> get copyWith => __$FlightSearchRequestCopyWithImpl<_FlightSearchRequest>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlightSearchRequestToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightSearchRequest&&(identical(other.depIata, depIata) || other.depIata == depIata)&&(identical(other.arrIata, arrIata) || other.arrIata == arrIata)&&(identical(other.flightDate, flightDate) || other.flightDate == flightDate)&&(identical(other.airlineIata, airlineIata) || other.airlineIata == airlineIata)&&(identical(other.priceMin, priceMin) || other.priceMin == priceMin)&&(identical(other.priceMax, priceMax) || other.priceMax == priceMax)&&(identical(other.limit, limit) || other.limit == limit));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,depIata,arrIata,flightDate,airlineIata,priceMin,priceMax,limit);

@override
String toString() {
  return 'FlightSearchRequest(depIata: $depIata, arrIata: $arrIata, flightDate: $flightDate, airlineIata: $airlineIata, priceMin: $priceMin, priceMax: $priceMax, limit: $limit)';
}


}

/// @nodoc
abstract mixin class _$FlightSearchRequestCopyWith<$Res> implements $FlightSearchRequestCopyWith<$Res> {
  factory _$FlightSearchRequestCopyWith(_FlightSearchRequest value, $Res Function(_FlightSearchRequest) _then) = __$FlightSearchRequestCopyWithImpl;
@override @useResult
$Res call({
 String? depIata, String? arrIata, String? flightDate, String? airlineIata, double? priceMin, double? priceMax, int limit
});




}
/// @nodoc
class __$FlightSearchRequestCopyWithImpl<$Res>
    implements _$FlightSearchRequestCopyWith<$Res> {
  __$FlightSearchRequestCopyWithImpl(this._self, this._then);

  final _FlightSearchRequest _self;
  final $Res Function(_FlightSearchRequest) _then;

/// Create a copy of FlightSearchRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? depIata = freezed,Object? arrIata = freezed,Object? flightDate = freezed,Object? airlineIata = freezed,Object? priceMin = freezed,Object? priceMax = freezed,Object? limit = null,}) {
  return _then(_FlightSearchRequest(
depIata: freezed == depIata ? _self.depIata : depIata // ignore: cast_nullable_to_non_nullable
as String?,arrIata: freezed == arrIata ? _self.arrIata : arrIata // ignore: cast_nullable_to_non_nullable
as String?,flightDate: freezed == flightDate ? _self.flightDate : flightDate // ignore: cast_nullable_to_non_nullable
as String?,airlineIata: freezed == airlineIata ? _self.airlineIata : airlineIata // ignore: cast_nullable_to_non_nullable
as String?,priceMin: freezed == priceMin ? _self.priceMin : priceMin // ignore: cast_nullable_to_non_nullable
as double?,priceMax: freezed == priceMax ? _self.priceMax : priceMax // ignore: cast_nullable_to_non_nullable
as double?,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
