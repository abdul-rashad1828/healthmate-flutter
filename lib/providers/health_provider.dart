import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

import '../db/database_helper.dart';
import '../models/health_record.dart';

class HealthProvider extends ChangeNotifier {
  final dbHelper = DatabaseHelper.instance;
  List<HealthRecord> records = [];

  Future<void> loadRecords() async {
    final Database db = await dbHelper.database;
    final data = await db.query('health_records', orderBy: 'date DESC');
    records = data.map((e) => HealthRecord.fromMap(e)).toList();
    notifyListeners();
  }

  Future<void> addRecord(HealthRecord record) async {
    final db = await dbHelper.database;
    await db.insert('health_records', record.toMap());
    loadRecords();
  }

  Future<void> updateRecord(HealthRecord record) async {
    final db = await dbHelper.database;
    await db.update(
      'health_records',
      record.toMap(),
      where: 'id=?',
      whereArgs: [record.id],
    );
    loadRecords();
  }

  Future<void> deleteRecord(int id) async {
    final db = await dbHelper.database;
    await db.delete('health_records', where: 'id=?', whereArgs: [id]);
    loadRecords();
  }

  void searchByDate(DateTime? date) async {
    final db = await dbHelper.database;
    if (date == null) {
      loadRecords();
      return;
    }
    final start =
        DateTime(date.year, date.month, date.day).toIso8601String();
    final end = DateTime(date.year, date.month, date.day + 1)
        .toIso8601String();

    final data = await db.query(
      'health_records',
      where: 'date >= ? AND date < ?',
      whereArgs: [start, end],
    );

    records = data.map((e) => HealthRecord.fromMap(e)).toList();
    notifyListeners();
  }

  int get todaySteps =>
      records.fold(0, (s, r) => s + r.steps);
  int get todayCalories =>
      records.fold(0, (s, r) => s + r.calories);
  int get todayWater =>
      records.fold(0, (s, r) => s + r.water);
}
