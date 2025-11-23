import 'package:flutter/foundation.dart';
import '../database/database.dart';
import '../models/health_record.dart';

class HealthProvider with ChangeNotifier {
  final DatabaseHelper _databaseHelper = DatabaseHelper();
  List<HealthRecord> _records = [];
  List<HealthRecord> _filteredRecords = [];
  bool _isLoading = false;

  List<HealthRecord> get records => _filteredRecords;
  bool get isLoading => _isLoading;

  HealthProvider() {
    loadRecords();
  }

  Future<void> loadRecords() async {
    _isLoading = true;
    notifyListeners();

    _records = await _databaseHelper.getAllRecords();
    _filteredRecords = _records;

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addRecord(HealthRecord record) async {
    await _databaseHelper.insertRecord(record);
    await loadRecords();
  }

  Future<void> updateRecord(HealthRecord record) async {
    await _databaseHelper.updateRecord(record);
    await loadRecords();
  }

  Future<void> deleteRecord(int id) async {
    await _databaseHelper.deleteRecord(id);
    await loadRecords();
  }

  void filterRecordsByDate(String date) {
    if (date.isEmpty) {
      _filteredRecords = _records;
    } else {
      _filteredRecords = _records.where((record) => record.date == date).toList();
    }
    notifyListeners();
  }

  void clearFilter() {
    _filteredRecords = _records;
    notifyListeners();
  }

  HealthRecord? getTodayRecord() {
    final today = DateTime.now().toString().split(' ')[0];
    try {
      return _records.firstWhere((record) => record.date == today);
    } catch (e) {
      return null;
    }
  }

  Map<String, dynamic> getTodaySummary() {
    final todayRecord = getTodayRecord();
    return {
      'steps': todayRecord?.steps ?? 0,
      'calories': todayRecord?.calories ?? 0,
      'water': todayRecord?.water ?? 0,
    };
  }
}