// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Bookmark _$BookmarkFromJson(Map<String, dynamic> json) => _Bookmark(
  id: json['id'] as String,
  flightId: json['flightId'] as String,
  flight: Flight.fromJson(json['flight'] as Map<String, dynamic>),
  bookmarkedAt: DateTime.parse(json['bookmarkedAt'] as String),
);

Map<String, dynamic> _$BookmarkToJson(_Bookmark instance) => <String, dynamic>{
  'id': instance.id,
  'flightId': instance.flightId,
  'flight': instance.flight,
  'bookmarkedAt': instance.bookmarkedAt.toIso8601String(),
};
