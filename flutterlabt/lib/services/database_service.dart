import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// SQLite service for local MVP storage.
class DatabaseService {
  DatabaseService._internal();

  static final DatabaseService instance = DatabaseService._internal();
  Database? _database;

  Future<Database> initDatabase() async {
    if (_database != null) {
      return _database!;
    }

    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, 'class_checkin.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE checkins (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            className TEXT,
            timestamp TEXT,
            latitude REAL,
            longitude REAL,
            previousTopic TEXT,
            expectedTopic TEXT,
            mood INTEGER
          )
        ''');

        await db.execute('''
          CREATE TABLE class_completions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            className TEXT,
            timestamp TEXT,
            latitude REAL,
            longitude REAL,
            learnedToday TEXT,
            feedback TEXT
          )
        ''');
      },
    );

    return _database!;
  }

  Future<void> insertCheckIn({
    required String className,
    required String timestamp,
    required double latitude,
    required double longitude,
    required String previousTopic,
    required String expectedTopic,
    required int mood,
  }) async {
    final db = await initDatabase();
    await db.insert(
      'checkins',
      <String, dynamic>{
        'className': className,
        'timestamp': timestamp,
        'latitude': latitude,
        'longitude': longitude,
        'previousTopic': previousTopic,
        'expectedTopic': expectedTopic,
        'mood': mood,
      },
    );
  }

  Future<void> insertClassCompletion({
    required String className,
    required String timestamp,
    required double latitude,
    required double longitude,
    required String learnedToday,
    required String feedback,
  }) async {
    final db = await initDatabase();
    await db.insert(
      'class_completions',
      <String, dynamic>{
        'className': className,
        'timestamp': timestamp,
        'latitude': latitude,
        'longitude': longitude,
        'learnedToday': learnedToday,
        'feedback': feedback,
      },
    );
  }

  Future<List<Map<String, dynamic>>> getCheckIns() async {
    final db = await initDatabase();
    return db.query('checkins', orderBy: 'id DESC');
  }

  Future<List<Map<String, dynamic>>> getClassCompletions() async {
    final db = await initDatabase();
    return db.query('class_completions', orderBy: 'id DESC');
  }
}

/// Example usage:
/// DatabaseService.instance.insertCheckIn(
///   className: 'Software Engineering',
///   timestamp: DateTime.now().toString(),
///   latitude: 14.072,
///   longitude: 100.607,
///   previousTopic: 'Flutter Layouts',
///   expectedTopic: 'State Management',
///   mood: 4,
/// );