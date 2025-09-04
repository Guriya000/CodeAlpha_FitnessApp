import 'package:get/get.dart';
import 'sleep_service.dart';

class SleepController extends GetxController {
  var sleepList = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchSleepRecords();
  }

  Future<void> fetchSleepRecords() async {
    final data = await SleepService.getSleepRecords();
    sleepList.value = data;
  }

  Future<void> addSleep(double hours, String date) async {
    await SleepService.addSleep(hours, date);
    fetchSleepRecords();
  }

  Future<void> updateSleep(int id, double hours, String date) async {
    await SleepService.updateSleep(id, hours, date);
    fetchSleepRecords();
  }

  Future<void> deleteSleep(int id) async {
    await SleepService.deleteSleep(id);
    fetchSleepRecords();
  }
}
