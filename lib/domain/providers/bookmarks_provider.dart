import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:skyscribe/data/local/bookmarks_database.dart';
import 'package:skyscribe/domain/entities/entities.dart';
import 'package:uuid/uuid.dart';

part 'bookmarks_provider.g.dart';

const _uuid = Uuid();
final _db = BookmarksDatabase.instance;

Duration? retry(int _, Object _) => null;

@Riverpod(keepAlive: true, retry: retry)
class BookmarksNotifier extends _$BookmarksNotifier {
  @override
  Future<List<Bookmark>> build() async => _loadBookmarks();

  Future<List<Bookmark>> _loadBookmarks() => _db.getAll();

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(_loadBookmarks);
  }

  void add(Flight flight) {
    final current = state.value;
    if (current == null) return;
    if (current.any((bookmark) => bookmark.flightId == flight.id)) return;

    final bookmark = Bookmark(
      id: _uuid.v4(),
      flightId: flight.id,
      flight: flight.copyWith(isBookmarked: true),
      bookmarkedAt: DateTime.now(),
    );

    state = AsyncData([...current, bookmark]);
    unawaited(_db.insert(bookmark));
  }

  void remove(String flightId) {
    final current = state.value;
    if (current == null) return;

    state = AsyncData([
      for (final bookmark in current)
        if (bookmark.flightId != flightId) bookmark,
    ]);
    unawaited(_db.delete(flightId));
  }

  bool isBookmarked(String flightId) {
    return state.value?.any((bookmark) => bookmark.flightId == flightId) ??
        false;
  }
}
