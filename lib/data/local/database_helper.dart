import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:kokpit_finans/data/local/database_config.dart';

/// Sqflite veritabanı yardımcısı - singleton, init edilmesi gerekir.
class DatabaseHelper {
  DatabaseHelper._();
  static final DatabaseHelper instance = DatabaseHelper._();

  static Database? _db;

  static const String _dbName = 'kokpit_finans.db';
  static const int _version = 1;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    return openDatabase(
      path,
      version: _version,
      onCreate: (db, version) async {
        await db.execute(DatabaseConfig.createExpenses);
      },
    );
  }

  Future<void> close() async {
    if (_db != null) {
      await _db!.close();
      _db = null;
    }
  }
}
