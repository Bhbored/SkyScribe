// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'paginated_flights.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PaginatedFlights {

 List<Flight> get items; int get limit; int get offset; int get count; int get total; bool get hasMoreResults; String? get notes;
/// Create a copy of PaginatedFlights
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PaginatedFlightsCopyWith<PaginatedFlights> get copyWith => _$PaginatedFlightsCopyWithImpl<PaginatedFlights>(this as PaginatedFlights, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PaginatedFlights&&const DeepCollectionEquality().equals(other.items, items)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.count, count) || other.count == count)&&(identical(other.total, total) || other.total == total)&&(identical(other.hasMoreResults, hasMoreResults) || other.hasMoreResults == hasMoreResults)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(items),limit,offset,count,total,hasMoreResults,notes);

@override
String toString() {
  return 'PaginatedFlights(items: $items, limit: $limit, offset: $offset, count: $count, total: $total, hasMoreResults: $hasMoreResults, notes: $notes)';
}


}

/// @nodoc
abstract mixin class $PaginatedFlightsCopyWith<$Res>  {
  factory $PaginatedFlightsCopyWith(PaginatedFlights value, $Res Function(PaginatedFlights) _then) = _$PaginatedFlightsCopyWithImpl;
@useResult
$Res call({
 List<Flight> items, int limit, int offset, int count, int total, bool hasMoreResults, String? notes
});




}
/// @nodoc
class _$PaginatedFlightsCopyWithImpl<$Res>
    implements $PaginatedFlightsCopyWith<$Res> {
  _$PaginatedFlightsCopyWithImpl(this._self, this._then);

  final PaginatedFlights _self;
  final $Res Function(PaginatedFlights) _then;

/// Create a copy of PaginatedFlights
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? limit = null,Object? offset = null,Object? count = null,Object? total = null,Object? hasMoreResults = null,Object? notes = freezed,}) {
  return _then(_self.copyWith(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<Flight>,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,hasMoreResults: null == hasMoreResults ? _self.hasMoreResults : hasMoreResults // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PaginatedFlights].
extension PaginatedFlightsPatterns on PaginatedFlights {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PaginatedFlights value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PaginatedFlights() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PaginatedFlights value)  $default,){
final _that = this;
switch (_that) {
case _PaginatedFlights():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PaginatedFlights value)?  $default,){
final _that = this;
switch (_that) {
case _PaginatedFlights() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Flight> items,  int limit,  int offset,  int count,  int total,  bool hasMoreResults,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PaginatedFlights() when $default != null:
return $default(_that.items,_that.limit,_that.offset,_that.count,_that.total,_that.hasMoreResults,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Flight> items,  int limit,  int offset,  int count,  int total,  bool hasMoreResults,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _PaginatedFlights():
return $default(_that.items,_that.limit,_that.offset,_that.count,_that.total,_that.hasMoreResults,_that.notes);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Flight> items,  int limit,  int offset,  int count,  int total,  bool hasMoreResults,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _PaginatedFlights() when $default != null:
return $default(_that.items,_that.limit,_that.offset,_that.count,_that.total,_that.hasMoreResults,_that.notes);case _:
  return null;

}
}

}

/// @nodoc


class _PaginatedFlights extends PaginatedFlights {
  const _PaginatedFlights({required final  List<Flight> items, required this.limit, required this.offset, required this.count, required this.total, this.hasMoreResults = false, this.notes}): _items = items,super._();
  

 final  List<Flight> _items;
@override List<Flight> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  int limit;
@override final  int offset;
@override final  int count;
@override final  int total;
@override@JsonKey() final  bool hasMoreResults;
@override final  String? notes;

/// Create a copy of PaginatedFlights
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaginatedFlightsCopyWith<_PaginatedFlights> get copyWith => __$PaginatedFlightsCopyWithImpl<_PaginatedFlights>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaginatedFlights&&const DeepCollectionEquality().equals(other._items, _items)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.count, count) || other.count == count)&&(identical(other.total, total) || other.total == total)&&(identical(other.hasMoreResults, hasMoreResults) || other.hasMoreResults == hasMoreResults)&&(identical(other.notes, notes) || other.notes == notes));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),limit,offset,count,total,hasMoreResults,notes);

@override
String toString() {
  return 'PaginatedFlights(items: $items, limit: $limit, offset: $offset, count: $count, total: $total, hasMoreResults: $hasMoreResults, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$PaginatedFlightsCopyWith<$Res> implements $PaginatedFlightsCopyWith<$Res> {
  factory _$PaginatedFlightsCopyWith(_PaginatedFlights value, $Res Function(_PaginatedFlights) _then) = __$PaginatedFlightsCopyWithImpl;
@override @useResult
$Res call({
 List<Flight> items, int limit, int offset, int count, int total, bool hasMoreResults, String? notes
});




}
/// @nodoc
class __$PaginatedFlightsCopyWithImpl<$Res>
    implements _$PaginatedFlightsCopyWith<$Res> {
  __$PaginatedFlightsCopyWithImpl(this._self, this._then);

  final _PaginatedFlights _self;
  final $Res Function(_PaginatedFlights) _then;

/// Create a copy of PaginatedFlights
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? limit = null,Object? offset = null,Object? count = null,Object? total = null,Object? hasMoreResults = null,Object? notes = freezed,}) {
  return _then(_PaginatedFlights(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<Flight>,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,hasMoreResults: null == hasMoreResults ? _self.hasMoreResults : hasMoreResults // ignore: cast_nullable_to_non_nullable
as bool,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
