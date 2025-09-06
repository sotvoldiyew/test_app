import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:test_app/core/models/event_model.dart';

class EventDB {
  static final EventDB instance = EventDB._init();
  static Database? _database;

  EventDB._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('events.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const textNullable = 'TEXT';
    const intType = 'INTEGER';

    await db.execute('''
    CREATE TABLE events (
      id $idType,
      title $textType,
      description $textNullable,
      location $textNullable,
      startTime $textType,   -- ISO8601 format
      endTime $textType,     -- ISO8601 format
      priorityColor $intType
    )
  ''');
  }


  Future<Event> insertEvent(Event event) async {
    final db = await instance.database;
    final id = await db.insert('events', event.toMap());
    return event.copyWith(id: id);
  }


  Future<List<Event>> getEvents() async {
    final db = await instance.database;
    final result = await db.query(
      'events',
      orderBy: 'startTime ASC',
    );
    return result.map((e) => Event.fromMap(e)).toList();
  }


  Future<int> deleteEvent(int id) async {
    final db = await instance.database;
    return db.delete('events', where: 'id = ?', whereArgs: [id]);
  }


  Future<int> updateEvent(Event event) async {
    debugPrint("db edit ishladi");
    debugPrint("Event--- ${event.title}");
    debugPrint("Event--- ${event.description}");
    debugPrint("Event--- ${event.startTime}");
    debugPrint("Event--- ${event.endTime}");
    debugPrint("Event--- ${event.id}");

    final db = await instance.database;
    final result = await db.update(
      'events',
      event.toMap(),
      where: 'id = ?',
      whereArgs: [event.id],
    );


    log("result ${result}");
   return result;
  }


  Future close() async {
    final db = await instance.database;
    await db.close();
  }

  static Future<void> deleteDb() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'events.db');
    await deleteDatabase(path);
    debugPrint("✅ Database deleted: $path");
  }
}
