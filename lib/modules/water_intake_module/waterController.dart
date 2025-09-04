import 'package:get/get.dart';
import 'water_service.dart';

class WaterController extends GetxController {
  var waterList = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchWaterIntake();
  }

  Future<void> fetchWaterIntake() async {
    final data = await WaterService.getWaterIntake();
    waterList.value = data;
  }

  Future<void> addWater(int amount, String date) async {
    await WaterService.addWaterIntake(amount, date);
    fetchWaterIntake();
  }

  Future<void> updateWater(int id, int amount, String date) async {
    await WaterService.updateWaterIntake(id, amount, date);
    fetchWaterIntake();
  }

  Future<void> deleteWater(int id) async {
    await WaterService.deleteWaterIntake(id);
    fetchWaterIntake();
  }
}
