import 'dart:convert';

import 'package:sqflite/sqflite.dart';
import 'package:skyscribe/domain/entities/entities.dart';

class BookmarksDatabase {
  BookmarksDatabase._();

  static final BookmarksDatabase instance = BookmarksDatabase._();

  Database? _db;

  Future<Database> get _database async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final path = '${await getDatabasesPath()}/bookmarks.db';
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, _) => db.execute('''
        CREATE TABLE bookmarks (
          flight_id TEXT PRIMARY KEY,
          data TEXT NOT NULL
        )
      '''),
    );
  }

  Future<List<Bookmark>> getAll() async {
    final db = await _database;
    final rows = await db.query('bookmarks');
    final bookmarks = rows
        .map(
          (row) => Bookmark.fromJson(
            jsonDecode(row['data']! as String) as Map<String, dynamic>,
          ),
        )
        .toList();
    bookmarks.sort((a, b) => b.bookmarkedAt.compareTo(a.bookmarkedAt));
    return bookmarks;
  }

  Future<void> insert(Bookmark bookmark) async {
    final db = await _database;
    await db.insert(
      'bookmarks',
      {
        'flight_id': bookmark.flightId,
        'data': jsonEncode({
          'id': bookmark.id,
          'flightId': bookmark.flightId,
          'flight': bookmark.flight.toJson(),
          'bookmarkedAt': bookmark.bookmarkedAt.toIso8601String(),
        }),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> delete(String flightId) async {
    final db = await _database;
    await db.delete(
      'bookmarks',
      where: 'flight_id = ?',
      whereArgs: [flightId],
    );
  }
}
