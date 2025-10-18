import 'dart:async';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import '../models/user.dart';
import '../models/teacher.dart';
import '../models/course.dart';
import '../models/schedule.dart';


class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('emploi_temps.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, fileName);
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL,
        email TEXT,
        dateNaissance TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE teachers (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        firstName TEXT,
        lastName TEXT,
        email TEXT,
        phone TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE courses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        description TEXT,
        teacherId INTEGER,
        FOREIGN KEY(teacherId) REFERENCES teachers(id) ON DELETE SET NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE schedules (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        courseId INTEGER,
        date TEXT,
        startTime TEXT,
        endTime TEXT,
        room TEXT,
        FOREIGN KEY(courseId) REFERENCES courses(id) ON DELETE CASCADE
      )
    ''');

    // Insert sample teacher/course/schedule for demo
    int tId = await db.insert('teachers', {
      'firstName': 'Amadou',
      'lastName': 'Traore',
      'email': 'amadou.traore@example.com',
      'phone': '00000000'
    });

    int cId = await db.insert('courses', {
      'name': 'Algorithmique',
      'description': 'Introduction aux algorithmes',
      'teacherId': tId
    });

    await db.insert('schedules', {
      'courseId': cId,
      'date': '2025-10-20',
      'startTime': '08:00',
      'endTime': '10:00',
      'room': 'A101'
    });
  }

  // --- Users CRUD ---
  Future<int> createUser(User user) async {
    final db = await instance.database;
    return await db.insert('users', user.toMap());
  }

  Future<User?> getUserByUsername(String username) async {
    final db = await instance.database;
    final maps = await db.query('users',
        where: 'username = ?', whereArgs: [username], limit: 1);
    if (maps.isNotEmpty) return User.fromMap(maps.first);
    return null;
  }

  Future<User?> getUserByEmail(String email) async {
  final db = await instance.database;
  final maps = await db.query('users', where: 'email = ?', whereArgs: [email], limit: 1);
  if (maps.isNotEmpty) return User.fromMap(maps.first);
  return null;
}


  Future<User?> getUserById(int id) async {
    final db = await instance.database;
    final maps = await db.query('users', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) return User.fromMap(maps.first);
    return null;
  }

  Future<int> updateUser(User user) async {
    final db = await instance.database;
    return db.update('users', user.toMap(), where: 'id = ?', whereArgs: [user.id]);
  }

  Future<int> deleteUser(int id) async {
    final db = await instance.database;
    return db.delete('users', where: 'id = ?', whereArgs: [id]);
  }

  // --- Teachers CRUD ---
  Future<int> createTeacher(Teacher t) async {
    final db = await instance.database;
    return db.insert('teachers', t.toMap());
  }

  Future<List<Teacher>> getAllTeachers() async {
    final db = await instance.database;
    final res = await db.query('teachers');
    return res.map((e) => Teacher.fromMap(e)).toList();
  }

  // --- Courses CRUD ---
  Future<int> createCourse(Course c) async {
    final db = await instance.database;
    return db.insert('courses', c.toMap());
  }


Future<List<Course>> getAllCourses() async {
    final db = await instance.database;
    final res = await db.query('courses');
    return res.map((e) => Course.fromMap(e)).toList();
  }

  Future<Course?> getCourseById(int id) async {
    final db = await instance.database;
    final maps = await db.query('courses', where: 'id = ?', whereArgs: [id]);
    if (maps.isNotEmpty) return Course.fromMap(maps.first);
    return null;
  }

  Future<int> updateCourse(Course c) async {
    final db = await instance.database;
    return db.update('courses', c.toMap(), where: 'id = ?', whereArgs: [c.id]);
  }

  Future<int> deleteCourse(int id) async {
    final db = await instance.database;
    return db.delete('courses', where: 'id = ?', whereArgs: [id]);
  }

  // --- Schedules CRUD ---
  Future<int> createSchedule(Schedule s) async {
    final db = await instance.database;
    return db.insert('schedules', s.toMap());
  }

  Future<List<Schedule>> getAllSchedules() async {
    final db = await instance.database;
    final res = await db.query('schedules', orderBy: 'date, startTime');
    return res.map((e) => Schedule.fromMap(e)).toList();
  }

  Future<List<Schedule>> getSchedulesByDate(String date) async {
    final db = await instance.database;
    final res = await db.query('schedules', where: 'date = ?', whereArgs: [date], orderBy: 'startTime');
    return res.map((e) => Schedule.fromMap(e)).toList();
  }

  Future<int> updateSchedule(Schedule s) async {
    final db = await instance.database;
    return db.update('schedules', s.toMap(), where: 'id = ?', whereArgs: [s.id]);
  }

  Future<int> deleteSchedule(int id) async {
    final db = await instance.database;
    return db.delete('schedules', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}