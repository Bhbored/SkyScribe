import 'package:freezed_annotation/freezed_annotation.dart';
import 'flight.dart';

part 'bookmark.freezed.dart';
part 'bookmark.g.dart';

@freezed
sealed class Bookmark with _$Bookmark {
  const factory Bookmark({
    required String id,
    required String flightId,
    required Flight flight,
    required DateTime bookmarkedAt,
  }) = _Bookmark;

  factory Bookmark.fromJson(Map<String, dynamic> json) =>
      _$BookmarkFromJson(json);
}
