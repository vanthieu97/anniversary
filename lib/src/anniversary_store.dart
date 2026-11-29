import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import 'anniversary_dates.dart';

class AnniversaryStore {
  AnniversaryStore(this._database);

  final Database _database;

  static Future<AnniversaryStore> open() async {
    final directory = await getApplicationDocumentsDirectory();
    final database = await openDatabase(
      path.join(directory.path, 'ky_niem.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE anniversaries (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            date TEXT NOT NULL,
            icon TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE settings (
            key TEXT PRIMARY KEY,
            value TEXT NOT NULL
          )
        ''');
      },
    );
    return AnniversaryStore(database);
  }

  Future<List<AnniversaryEntry>> anniversaries() async {
    final rows = await _database.query(
      'anniversaries',
      orderBy: 'name COLLATE NOCASE',
    );
    return [
      for (final row in rows)
        AnniversaryEntry(
          id: row['id'] as String,
          name: row['name'] as String,
          date: row['date'] as String,
          icon: row['icon'] as String,
        ),
    ];
  }

  Future<void> saveAnniversary(AnniversaryEntry entry) {
    return _database.insert('anniversaries', {
      'id': entry.id,
      'name': entry.name,
      'date': entry.date,
      'icon': entry.icon,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> deleteAnniversary(String id) {
    return _database.delete('anniversaries', where: 'id = ?', whereArgs: [id]);
  }

  Future<String?> setting(String key) async {
    final rows = await _database.query(
      'settings',
      columns: ['value'],
      where: 'key = ?',
      whereArgs: [key],
      limit: 1,
    );
    if (rows.isEmpty) {
      return null;
    }
    return rows.first['value'] as String?;
  }

  Future<void> setSetting(String key, String value) {
    return _database.insert('settings', {
      'key': key,
      'value': value,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }
}
