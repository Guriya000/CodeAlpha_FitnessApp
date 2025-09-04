import 'package:fitness_tracker_app/data/local_storage_service.dart';

class StepsService {
  static const String table = "steps";

  // Add new steps
  static Future<int> addSteps(int count, String date) async {
    return await LocalStorageService.insert(table, {
      "count": count,
      "date": date,
    });
  }

  // Get all steps
  static Future<List<Map<String, dynamic>>> getSteps() async {
    return await LocalStorageService.query(table);
  }

  // Delete a record
  static Future<int> deleteSteps(int id) async {
    return await LocalStorageService.delete(table, id);
  }

  // Update a record
  static Future<int> updateSteps(int id, int count, String date) async {
    return await LocalStorageService.update(table, {
      "id": id,
      "count": count,
      "date": date,
    });
  }
}
