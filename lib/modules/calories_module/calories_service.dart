import 'package:fitness_tracker_app/data/local_storage_service.dart';

class CaloriesService {
  static const String table = "calories";

  // Add calorie entry
  static Future<int> addCalories(String type, int amount, String date) async {
    return await LocalStorageService.insert(table, {
      "type": type,
      "amount": amount,
      "date": date,
    });
  }

  // Get all calories records
  static Future<List<Map<String, dynamic>>> getCalories() async {
    return await LocalStorageService.query(table);
  }

  // Delete calories record
  static Future<int> deleteCalories(int id) async {
    return await LocalStorageService.delete(table, id);
  }

  // Update calories record
  static Future<int> updateCalories(
    int id,
    String type,
    int amount,
    String date,
  ) async {
    return await LocalStorageService.update(table, {
      "id": id,
      "note": type,
      "amount": amount,
      "date": date,
    });
  }
}
