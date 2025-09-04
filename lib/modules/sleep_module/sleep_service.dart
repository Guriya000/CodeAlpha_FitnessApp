import 'package:fitness_tracker_app/data/local_storage_service.dart';

class SleepService {
  static const String tableName = "sleep_tracker";

  static Future<List<Map<String, dynamic>>> getSleepRecords() async {
    return await LocalStorageService.query(tableName);
  }

  static Future<int> addSleep(double hours, String date) async {
    return await LocalStorageService.insert(tableName, {
      'hours': hours,
      'date': date,
    });
  }

  static Future<int> updateSleep(int id, double hours, String date) async {
    return await LocalStorageService.update(tableName, {
      'id': id,
      'hours': hours,
      'date': date,
    });
  }

  static Future<int> deleteSleep(int id) async {
    return await LocalStorageService.delete(tableName, id);
  }
}
