import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite/sqlite_api.dart';

class DatabaseHelper {
  static final DatabaseHelper instanceDb = DatabaseHelper._init();
  static Database? _conDb;

  DatabaseHelper._init();

  Future<Database> get conDb async {
    if (_conDb != null) return _conDb!;
    _conDb = await _initDb('barber_booking.db');
    return _conDb!;
  }

  Future<Database> _initDb(String filePath) async {
    var dbPath = await getDatabasesPath();
    var path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    var sql = ''' 
              CREATE TABLE booking (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              booking_date TEXT NOT NULL,
              booking_time TEXT NOT NULL,
              booking_service TEXT NOT NULL,
              UNIQUE(booking_date, booking_time)
              )
    ''';
    await db.execute(sql);
  }
}
