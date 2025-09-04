import 'package:fitness_tracker_app/data/local_storage_service.dart';

class WorkoutsService {
  static const String table = "workouts";

  // Add workout
  static Future<int> addWorkout(String type, int duration, String date) async {
    return await LocalStorageService.insert(table, {
      "type": type,
      "duration": duration,
      "date": date,
    });
  }

  // Get all workouts
  static Future<List<Map<String, dynamic>>> getWorkouts() async {
    return await LocalStorageService.query(table);
  }

  // Delete workout
  static Future<int> deleteWorkout(int id) async {
    return await LocalStorageService.delete(table, id);
  }

  // Update workout
  static Future<int> updateWorkout(
    int id,
    String type,
    int duration,
    String date,
  ) async {
    return await LocalStorageService.update(table, {
      "id": id,
      "type": type,
      "duration": duration,
      "date": date,
    });
  }
}
