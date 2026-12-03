import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

/// Ouvre la base SQLite de l'application, une seule fois.
/// Tous les stockages (likes, consommation) passent par [AppDatabase.instance].
class AppDatabase {
  AppDatabase._();

  static final instance = AppDatabase._();

  static const _fileName = 'food_app.db';
  static const _version = 1;

  Future<Database>? _database;

  /// La première demande ouvre la base ; les suivantes réutilisent la même.
  Future<Database> get database => _database ??= _open();

  Future<Database> _open() async {
    // Sur le web, sqflite n'existe pas : on passe par la version WebAssembly.
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    }

    final path = kIsWeb ? _fileName : join(await getDatabasesPath(), _fileName);

    return openDatabase(path, version: _version, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE liked_products (
        code        TEXT PRIMARY KEY,
        name        TEXT,
        brands      TEXT,
        image_url   TEXT,
        nutriscore  TEXT,
        kcal_100g   REAL,
        ingredients TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE consumption_entries (
        id       INTEGER PRIMARY KEY AUTOINCREMENT,
        code     TEXT NOT NULL,
        name     TEXT,
        grams    REAL NOT NULL,
        calories REAL NOT NULL,
        date     TEXT NOT NULL
      )
    ''');
  }
}
