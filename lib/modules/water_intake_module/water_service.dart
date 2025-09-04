import 'package:fitness_tracker_app/data/local_storage_service.dart';

class WaterService {
  static const String tableName = "water_intake";

  static Future<List<Map<String, dynamic>>> getWaterIntake() async {
    return await LocalStorageService.query(tableName);
  }

  static Future<int> addWaterIntake(int amount, String date) async {
    return await LocalStorageService.insert(tableName, {
      'amount': amount,
      'date': date,
    });
  }

  static Future<int> updateWaterIntake(int id, int amount, String date) async {
    return await LocalStorageService.update(tableName, {
      'id': id,
      'amount': amount,
      'date': date,
    });
  }

  static Future<int> deleteWaterIntake(int id) async {
    return await LocalStorageService.delete(tableName, id);
  }
}
