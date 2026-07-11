// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flight_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FlightFilter {

 String? get fromCode; String? get toCode; DateTime? get departureDate; CabinClass? get cabin; double? get maxPrice; int? get maxStops; SortBy get sortBy;
/// Create a copy of FlightFilter
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlightFilterCopyWith<FlightFilter> get copyWith => _$FlightFilterCopyWithImpl<FlightFilter>(this as FlightFilter, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlightFilter&&(identical(other.fromCode, fromCode) || other.fromCode == fromCode)&&(identical(other.toCode, toCode) || other.toCode == toCode)&&(identical(other.departureDate, departureDate) || other.departureDate == departureDate)&&(identical(other.cabin, cabin) || other.cabin == cabin)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.maxStops, maxStops) || other.maxStops == maxStops)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy));
}


@override
int get hashCode => Object.hash(runtimeType,fromCode,toCode,departureDate,cabin,maxPrice,maxStops,sortBy);

@override
String toString() {
  return 'FlightFilter(fromCode: $fromCode, toCode: $toCode, departureDate: $departureDate, cabin: $cabin, maxPrice: $maxPrice, maxStops: $maxStops, sortBy: $sortBy)';
}


}

/// @nodoc
abstract mixin class $FlightFilterCopyWith<$Res>  {
  factory $FlightFilterCopyWith(FlightFilter value, $Res Function(FlightFilter) _then) = _$FlightFilterCopyWithImpl;
@useResult
$Res call({
 String? fromCode, String? toCode, DateTime? departureDate, CabinClass? cabin, double? maxPrice, int? maxStops, SortBy sortBy
});




}
/// @nodoc
class _$FlightFilterCopyWithImpl<$Res>
    implements $FlightFilterCopyWith<$Res> {
  _$FlightFilterCopyWithImpl(this._self, this._then);

  final FlightFilter _self;
  final $Res Function(FlightFilter) _then;

/// Create a copy of FlightFilter
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fromCode = freezed,Object? toCode = freezed,Object? departureDate = freezed,Object? cabin = freezed,Object? maxPrice = freezed,Object? maxStops = freezed,Object? sortBy = null,}) {
  return _then(_self.copyWith(
fromCode: freezed == fromCode ? _self.fromCode : fromCode // ignore: cast_nullable_to_non_nullable
as String?,toCode: freezed == toCode ? _self.toCode : toCode // ignore: cast_nullable_to_non_nullable
as String?,departureDate: freezed == departureDate ? _self.departureDate : departureDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cabin: freezed == cabin ? _self.cabin : cabin // ignore: cast_nullable_to_non_nullable
as CabinClass?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,maxStops: freezed == maxStops ? _self.maxStops : maxStops // ignore: cast_nullable_to_non_nullable
as int?,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as SortBy,
  ));
}

}


/// Adds pattern-matching-related methods to [FlightFilter].
extension FlightFilterPatterns on FlightFilter {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlightFilter value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlightFilter() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlightFilter value)  $default,){
final _that = this;
switch (_that) {
case _FlightFilter():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlightFilter value)?  $default,){
final _that = this;
switch (_that) {
case _FlightFilter() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? fromCode,  String? toCode,  DateTime? departureDate,  CabinClass? cabin,  double? maxPrice,  int? maxStops,  SortBy sortBy)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlightFilter() when $default != null:
return $default(_that.fromCode,_that.toCode,_that.departureDate,_that.cabin,_that.maxPrice,_that.maxStops,_that.sortBy);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? fromCode,  String? toCode,  DateTime? departureDate,  CabinClass? cabin,  double? maxPrice,  int? maxStops,  SortBy sortBy)  $default,) {final _that = this;
switch (_that) {
case _FlightFilter():
return $default(_that.fromCode,_that.toCode,_that.departureDate,_that.cabin,_that.maxPrice,_that.maxStops,_that.sortBy);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? fromCode,  String? toCode,  DateTime? departureDate,  CabinClass? cabin,  double? maxPrice,  int? maxStops,  SortBy sortBy)?  $default,) {final _that = this;
switch (_that) {
case _FlightFilter() when $default != null:
return $default(_that.fromCode,_that.toCode,_that.departureDate,_that.cabin,_that.maxPrice,_that.maxStops,_that.sortBy);case _:
  return null;

}
}

}

/// @nodoc


class _FlightFilter implements FlightFilter {
  const _FlightFilter({this.fromCode, this.toCode, this.departureDate, this.cabin, this.maxPrice, this.maxStops, this.sortBy = SortBy.price});
  

@override final  String? fromCode;
@override final  String? toCode;
@override final  DateTime? departureDate;
@override final  CabinClass? cabin;
@override final  double? maxPrice;
@override final  int? maxStops;
@override@JsonKey() final  SortBy sortBy;

/// Create a copy of FlightFilter
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlightFilterCopyWith<_FlightFilter> get copyWith => __$FlightFilterCopyWithImpl<_FlightFilter>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlightFilter&&(identical(other.fromCode, fromCode) || other.fromCode == fromCode)&&(identical(other.toCode, toCode) || other.toCode == toCode)&&(identical(other.departureDate, departureDate) || other.departureDate == departureDate)&&(identical(other.cabin, cabin) || other.cabin == cabin)&&(identical(other.maxPrice, maxPrice) || other.maxPrice == maxPrice)&&(identical(other.maxStops, maxStops) || other.maxStops == maxStops)&&(identical(other.sortBy, sortBy) || other.sortBy == sortBy));
}


@override
int get hashCode => Object.hash(runtimeType,fromCode,toCode,departureDate,cabin,maxPrice,maxStops,sortBy);

@override
String toString() {
  return 'FlightFilter(fromCode: $fromCode, toCode: $toCode, departureDate: $departureDate, cabin: $cabin, maxPrice: $maxPrice, maxStops: $maxStops, sortBy: $sortBy)';
}


}

/// @nodoc
abstract mixin class _$FlightFilterCopyWith<$Res> implements $FlightFilterCopyWith<$Res> {
  factory _$FlightFilterCopyWith(_FlightFilter value, $Res Function(_FlightFilter) _then) = __$FlightFilterCopyWithImpl;
@override @useResult
$Res call({
 String? fromCode, String? toCode, DateTime? departureDate, CabinClass? cabin, double? maxPrice, int? maxStops, SortBy sortBy
});




}
/// @nodoc
class __$FlightFilterCopyWithImpl<$Res>
    implements _$FlightFilterCopyWith<$Res> {
  __$FlightFilterCopyWithImpl(this._self, this._then);

  final _FlightFilter _self;
  final $Res Function(_FlightFilter) _then;

/// Create a copy of FlightFilter
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fromCode = freezed,Object? toCode = freezed,Object? departureDate = freezed,Object? cabin = freezed,Object? maxPrice = freezed,Object? maxStops = freezed,Object? sortBy = null,}) {
  return _then(_FlightFilter(
fromCode: freezed == fromCode ? _self.fromCode : fromCode // ignore: cast_nullable_to_non_nullable
as String?,toCode: freezed == toCode ? _self.toCode : toCode // ignore: cast_nullable_to_non_nullable
as String?,departureDate: freezed == departureDate ? _self.departureDate : departureDate // ignore: cast_nullable_to_non_nullable
as DateTime?,cabin: freezed == cabin ? _self.cabin : cabin // ignore: cast_nullable_to_non_nullable
as CabinClass?,maxPrice: freezed == maxPrice ? _self.maxPrice : maxPrice // ignore: cast_nullable_to_non_nullable
as double?,maxStops: freezed == maxStops ? _self.maxStops : maxStops // ignore: cast_nullable_to_non_nullable
as int?,sortBy: null == sortBy ? _self.sortBy : sortBy // ignore: cast_nullable_to_non_nullable
as SortBy,
  ));
}


}

// dart format on
