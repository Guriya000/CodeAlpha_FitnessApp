import 'package:fitness_tracker_app/modules/calories_module/calories_service.dart';
import 'package:get/get.dart';

class CaloriesController extends GetxController {
  var calories = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchCalories();
  }

  Future<void> fetchCalories() async {
    final data = await CaloriesService.getCalories();
    calories.assignAll(data);
  }

  Future<void> addCalories(String type, int amount, String date) async {
    await CaloriesService.addCalories(type, amount, date);
    fetchCalories();
  }

  Future<void> updateCalories(
    int id,
    String type,
    int amount,
    String date,
  ) async {
    await CaloriesService.updateCalories(id, type, amount, date);
    fetchCalories();
  }

  Future<void> deleteCalories(int id) async {
    await CaloriesService.deleteCalories(id);
    fetchCalories();
  }
}
