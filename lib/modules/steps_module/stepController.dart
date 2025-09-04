import 'package:get/get.dart';
import 'step_service.dart';

class StepsController extends GetxController {
  var stepsList = [].obs;

  @override
  void onInit() {
    super.onInit();
    fetchSteps();
  }

  // Helper: hamesha yyyy-MM-dd return kare
  String _formattedDate([DateTime? date]) {
    final now = date ?? DateTime.now();
    return "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
  }

  Future<void> fetchSteps() async {
    final data = await StepsService.getSteps();
    stepsList.value = data;
  }

  Future<void> addStep(int count, String? date) async {
    final finalDate = (date == null || date.isEmpty) ? _formattedDate() : date;
    await StepsService.addSteps(count, finalDate);
    await fetchSteps();
  }

  Future<void> updateStep(int id, int count, String? date) async {
    final finalDate = (date == null || date.isEmpty) ? _formattedDate() : date;
    await StepsService.updateSteps(id, count, finalDate);
    await fetchSteps();
  }

  Future<void> deleteStep(int id) async {
    await StepsService.deleteSteps(id);
    await fetchSteps();
  }
}

// import 'package:get/get.dart';
// import 'package:pedometer/pedometer.dart';
// import 'step_service.dart';

// class StepsController extends GetxController {
//   var stepsList = [].obs; // DB wali list
//   var todaySteps = 0.obs; // live steps from pedometer
//   Stream<StepCount>? _stepCountStream;

//   @override
//   void onInit() {
//     super.onInit();
//     fetchSteps();
//     initPedometer();
//   }

//   // ✅ Helper: hamesha yyyy-MM-dd return kare
//   String _formattedDate([DateTime? date]) {
//     final now = date ?? DateTime.now();
//     return "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
//   }

//   // ✅ Pedometer init
//   void initPedometer() {
//     try {
//       _stepCountStream = Pedometer.stepCountStream;
//       _stepCountStream?.listen(onStepCount).onError(onStepCountError);
//     } catch (e) {
//       print("Pedometer init error: $e");
//     }
//   }

//   // ✅ Step update hone pr
//   void onStepCount(StepCount event) async {
//     todaySteps.value = event.steps;
//     String todayDate = _formattedDate();

//     // check agar DB me aaj ka record already hai
//     var existing = stepsList.firstWhereOrNull((s) => s['date'] == todayDate);

//     if (existing != null) {
//       // update
//       await updateStep(existing['id'], todaySteps.value, todayDate);
//     } else {
//       // insert
//       await addStep(todaySteps.value, todayDate);
//     }
//   }

//   void onStepCountError(error) {
//     print("Step Count Error: $error");
//   }

//   // ==================== DB Methods ====================

//   Future<void> fetchSteps() async {
//     final data = await StepsService.getSteps();
//     stepsList.value = data;
//   }

//   Future<void> addStep(int count, String? date) async {
//     final finalDate = (date == null || date.isEmpty) ? _formattedDate() : date;
//     await StepsService.addSteps(count, finalDate);
//     await fetchSteps();
//   }

//   Future<void> updateStep(int id, int count, String? date) async {
//     final finalDate = (date == null || date.isEmpty) ? _formattedDate() : date;
//     await StepsService.updateSteps(id, count, finalDate);
//     await fetchSteps();
//   }

//   Future<void> deleteStep(int id) async {
//     await StepsService.deleteSteps(id);
//     await fetchSteps();
//   }
// }
