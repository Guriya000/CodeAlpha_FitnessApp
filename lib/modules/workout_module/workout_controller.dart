import 'package:get/get.dart';
import 'workout_service.dart';

class WorkoutsController extends GetxController {
  var workouts = [].obs; // Observable list for UI

  @override
  void onInit() {
    super.onInit();
    fetchWorkouts();
  }

  // Helper function: always return yyyy-MM-dd
  String _formattedDate([DateTime? date]) {
    final now = date ?? DateTime.now();
    return "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
  }

  Future<void> fetchWorkouts() async {
    final data = await WorkoutsService.getWorkouts();
    workouts.value = data;
  }

  Future<void> addWorkout(String type, int duration, String? date) async {
    final finalDate = (date == null || date.isEmpty) ? _formattedDate() : date;
    await WorkoutsService.addWorkout(type, duration, finalDate);
    await fetchWorkouts(); // refresh list
  }

  Future<void> updateWorkout(
    int id,
    String type,
    int duration,
    String? date,
  ) async {
    final finalDate = (date == null || date.isEmpty) ? _formattedDate() : date;
    await WorkoutsService.updateWorkout(id, type, duration, finalDate);
    await fetchWorkouts();
  }

  Future<void> deleteWorkout(int id) async {
    await WorkoutsService.deleteWorkout(id);
    await fetchWorkouts();
  }
}
