import 'package:fitness_tracker_app/modules/sleep_module/sleepController.dart';
import 'package:fitness_tracker_app/modules/water_intake_module/waterController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';

// ✅ Import Controllers
import 'package:fitness_tracker_app/modules/calories_module/caloriesController.dart';
import 'package:fitness_tracker_app/modules/steps_module/stepController.dart';
import 'package:fitness_tracker_app/modules/workout_module/workout_controller.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatefulWidget {
  DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final CaloriesController caloriesController = Get.put(CaloriesController());
  final StepsController stepsController = Get.put(StepsController());
  final WorkoutsController workoutsController = Get.put(WorkoutsController());
  final SleepController sleepController = Get.put(SleepController());
  final WaterController waterController = Get.put(WaterController());

  // 🎯 Daily Targets
  final int calorieGoal = 2000;
  final int stepsGoal = 5000;
  final int workoutGoal = 3;
  final int waterGoal = 8;
  final int sleepGoal = 8;

  // ✅ Today’s Date Formatter
  String _todayDate() {
    final now = DateTime.now();
    return "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
  }

  String todayDay = DateFormat('EEEE').format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        title: Text(
          "Fitness Tracker",
          style: GoogleFonts.poppins(
            letterSpacing: 1,
            color: Colors.deepPurple.shade700,
            fontWeight: FontWeight.w700,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 12, top: 8, bottom: 8),
          child: Image.asset("assets/ff.png", height: 50),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 0, bottom: 6, right: 16, left: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // ✅ Show Today’s Date
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "${todayDay} / ",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade700,
                  ),
                ),

                Text(
                  "${_todayDate()}",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red.shade700,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            // ===== Today Summary =====
            Obx(() {
              int todayCalories = caloriesController.calories
                  .where((c) => c['date'] == _todayDate())
                  .fold(0, (sum, c) => sum + (c['amount'] as int));

              int todaySteps = stepsController.stepsList
                  .where((s) => s['date'] == _todayDate())
                  .fold(0, (sum, s) => sum + (s['count'] as int));

              int todayWorkouts = workoutsController.workouts
                  .where((w) => w['date'] == _todayDate())
                  .length;

              int todayWater = waterController.waterList
                  .where((w) => w['date'] == _todayDate())
                  .fold(0, (sum, w) => sum + (w['amount'] as int));

              double todaySleep = sleepController.sleepList
                  .where((s) => s['date'] == _todayDate())
                  .fold<double>(0.0, (sum, s) => sum + (s['hours'] as double));

              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _summaryCard("Calories", todayCalories.toString()),
                      _summaryCard("Steps", todaySteps.toString()),
                      _summaryCard("Workouts", todayWorkouts.toString()),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _summaryCard("Water", todayWater.toString()),
                      _summaryCard("Sleep", todaySleep.toStringAsFixed(1)),
                    ],
                  ),
                ],
              );
            }),
            const SizedBox(height: 20),

            Obx(() {
              // Today’s Data
              int todayCalories = caloriesController.calories
                  .where((c) => c['date'] == _todayDate())
                  .fold(0, (sum, c) => sum + (c['amount'] as int));

              int todaySteps = stepsController.stepsList
                  .where((s) => s['date'] == _todayDate())
                  .fold(0, (sum, s) => sum + (s['count'] as int));

              int todayWorkouts = workoutsController.workouts
                  .where((w) => w['date'] == _todayDate())
                  .length;

              int todayWater = waterController.waterList
                  .where((w) => w['date'] == _todayDate())
                  .fold(0, (sum, w) => sum + (w['amount'] as int));

              double todaySleep = sleepController.sleepList
                  .where((s) => s['date'] == _todayDate())
                  .fold<double>(0.0, (sum, s) => sum + (s['hours'] as double));

              // 🔹 Health Score Calculation
              double score = 0;
              score += (todayCalories / 2000) * 20;
              score += (todaySteps / 10000) * 20;
              score += (todayWorkouts / 1) * 20;
              score += (todayWater / 8) * 20;
              score += (todaySleep / 8) * 20;

              if (score > 100) score = 100; // max cap

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Overall Health Score: ${score.toStringAsFixed(1)} / 100",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple.shade700,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 🔹 Chart
                  SizedBox(
                    height: 200,
                    child: PieChart(
                      PieChartData(
                        sections: [
                          PieChartSectionData(
                            value: score,
                            gradient: LinearGradient(
                              colors: [
                                Colors.brown.shade300,
                                Colors.amber.shade500,

                                Colors.pink.shade500,
                                Colors.blue,
                              ],
                            ),

                            title: "${score.toStringAsFixed(0)}%",
                            radius: 40,
                            titleStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          PieChartSectionData(
                            value: 100 - score,
                            color: Colors.white54,
                            title: "",
                            radius: 40,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            }),

            // ===== Daily Progress =====
            Text(
              "Daily Progress",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple.shade700,
              ),
            ),
            const SizedBox(height: 10),
            Obx(() {
              int todayCalories = caloriesController.calories
                  .where((c) => c['date'] == _todayDate())
                  .fold(0, (sum, c) => sum + (c['amount'] as int));
              int todaySteps = stepsController.stepsList
                  .where((s) => s['date'] == _todayDate())
                  .fold(0, (sum, s) => sum + (s['count'] as int));

              int todayWorkouts = workoutsController.workouts
                  .where((w) => w['date'] == _todayDate())
                  .length;
              int todayWater = waterController.waterList
                  .where((w) => w['date'] == _todayDate())
                  .fold(0, (sum, w) => sum + (w['amount'] as int));

              double todaySleep = sleepController.sleepList
                  .where((s) => s['date'] == _todayDate())
                  .fold<double>(0.0, (sum, s) => sum + (s['hours'] as double));

              return Column(
                children: [
                  _progressTile(
                    "Calories",
                    todayCalories,
                    calorieGoal,
                    Colors.orange,
                  ),
                  _progressTile("Steps", todaySteps, stepsGoal, Colors.blue),
                  _progressTile(
                    "Workouts",
                    todayWorkouts,
                    workoutGoal,
                    Colors.green,
                  ),
                  _progressTile(
                    "Water Intake",
                    todayWater,
                    waterGoal,
                    Colors.purple,
                  ),
                  _progressTile(
                    "Sleep",
                    (todaySleep ?? 0.0).toInt(),
                    sleepGoal,
                    Colors.brown.shade300,
                  ),
                ],
              );
            }),

            const SizedBox(height: 20),

            // ===== Weekly Calories Progress =====
            Text(
              "Weekly Calories Progress",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple.shade700,
              ),
            ),
            Obx(() {
              final weeklyData = _groupByWeek(
                caloriesController.calories,
                "amount",
              );
              return _barChart(weeklyData, Colors.orange);
            }),

            const SizedBox(height: 20),

            // ===== Weekly Steps Progress =====
            Text(
              "Weekly Steps Progress",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple.shade700,
              ),
            ),
            Obx(() {
              final weeklyData = _groupByWeek(
                stepsController.stepsList,
                "count",
              );
              return _barChart(weeklyData, Colors.blue);
            }),

            const SizedBox(height: 20),

            // ===== Weekly Workouts Progress =====
            Text(
              "Weekly Workouts Progress",
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple.shade700,
              ),
            ),
            Obx(() {
              final weeklyData = _groupByWeek(
                workoutsController.workouts,
                "workout",
              );
              return _barChart(weeklyData, Colors.teal, isWorkout: true);
            }),
          ],
        ),
      ),
    );
  }

  // ===== Summary Card Widget =====
  Widget _summaryCard(String title, String value) {
    return Card(
      elevation: 3,
      child: Container(
        padding: const EdgeInsets.all(12),
        width: 100,
        height: 80,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===== Progress Tile Widget =====
  Widget _progressTile(String title, int value, int goal, Color color) {
    double progress = (value / goal).clamp(0.0, 1.0);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LinearProgressIndicator(
              value: progress,
              color: color,
              backgroundColor: Colors.grey.shade300,
              minHeight: 8,
              borderRadius: BorderRadius.circular(4),
            ),
            const SizedBox(height: 4),
            Text(
              "$value / $goal",
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  // ===== Improved Bar Chart Builder with Fixed Y-axis =====
  Widget _barChart(Map<int, int> data, Color color, {bool isWorkout = false}) {
    // Calculate max value with proper handling for empty data
    final maxValue = data.values.isEmpty
        ? (isWorkout ? 1 : 100)
        : data.values.reduce((a, b) => a > b ? a : b);

    // Calculate appropriate interval based on max value
    final interval = _calculateInterval(maxValue.toDouble());

    return SizedBox(
      height: 200,
      width: double.infinity,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxValue.toDouble() * 1.1, // Add 10% padding at top
          minY: 0,
          barTouchData: BarTouchData(enabled: true),
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (double value, TitleMeta meta) {
                  const days = [
                    'Mon',
                    'Tue',
                    'Wed',
                    'Thu',
                    'Fri',
                    'Sat',
                    'Sun',
                  ];
                  if (value >= 0 && value < days.length) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        days[value.toInt()],
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  }
                  return const Text('');
                },
              ),
            ),
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                getTitlesWidget: (double value, TitleMeta meta) {
                  // Only show labels at interval points, not for every value
                  if (value == 0 || value % interval != 0) {
                    return const Text('');
                  }
                  return Text(
                    value.toInt().toString(),
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  );
                },
                interval: interval,
              ),
            ),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: interval,
            getDrawingHorizontalLine: (value) =>
                FlLine(color: Colors.grey[300], strokeWidth: 1),
          ),
          borderData: FlBorderData(show: false),
          barGroups: data.entries
              .map(
                (e) => BarChartGroupData(
                  x: e.key,
                  barRods: [
                    BarChartRodData(
                      toY: e.value.toDouble(),
                      color: color,
                      width: 12,
                      borderRadius: BorderRadius.circular(1),
                    ),
                  ],
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  // Helper function to calculate appropriate interval based on max value
  double _calculateInterval(double maxValue) {
    if (maxValue <= 10) return 2;
    if (maxValue <= 20) return 5;
    if (maxValue <= 50) return 10;
    if (maxValue <= 100) return 20;
    if (maxValue <= 200) return 50;
    if (maxValue <= 500) return 100;
    if (maxValue <= 1000) return 200;
    if (maxValue <= 2000) return 500;
    return 1000;
  }

  // ===== Group By Week =====
  Map<int, int> _groupByWeek(List data, String field) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    Map<int, int> weeklyTotals = {for (var i = 0; i < 7; i++) i: 0};

    for (var record in data) {
      DateTime date = DateTime.tryParse(record['date']) ?? now;
      int diff = date.difference(startOfWeek).inDays;
      if (diff >= 0 && diff < 7) {
        if (field == "workout") {
          weeklyTotals[diff] = (weeklyTotals[diff] ?? 0) + 1; // workout count
        } else {
          weeklyTotals[diff] =
              (weeklyTotals[diff] ?? 0) + (record[field] as int);
        }
      }
    }

    return weeklyTotals;
  }
}
