import 'package:fitness_tracker_app/modules/calories_module/calories_screen.dart';
import 'package:fitness_tracker_app/modules/dashboard_module/dashboard_screen.dart';
import 'package:fitness_tracker_app/modules/sleep_module/sleep_screen.dart';
import 'package:fitness_tracker_app/modules/steps_module/step_screen.dart';
import 'package:fitness_tracker_app/modules/water_intake_module/water_screen.dart';
import 'package:fitness_tracker_app/modules/workout_module/workout_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sqfliteFfiInit();
  databaseFactory = databaseFactoryFfi;
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    DashboardScreen(),
    StepsScreen(),
    WorkoutScreen(),
    CaloriesScreen(),
    WaterIntakeScreen(),
    SleepScreen(),
  ];
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Fitness Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 170, 205, 228),
          primary: Colors.blue.shade100,
          secondary: Colors.grey.shade100,
          onPrimary: Color(0xFFEA4335),
          tertiary: Color(0xFFFBBC05),
          background: Color(0xFFF8F9FA),
          onSecondary: Colors.black,
          surface: Colors.grey.shade200,
        ),
      ),
      home: Scaffold(
        backgroundColor: Colors.blue.shade100,
        body: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.grey.shade300, Colors.blue.shade200],
              transform: GradientRotation(0.5),
            ),
          ),
          child: _screens[_currentIndex],
        ),

        bottomNavigationBar: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedFontSize: 14,
            unselectedFontSize: 12,
            items: [
              BottomNavigationBarItem(
                icon: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  padding: _currentIndex == 0
                      ? EdgeInsets.all(8)
                      : EdgeInsets.all(0),
                  decoration: _currentIndex == 0
                      ? BoxDecoration(
                          color: Colors.blue.shade700,
                          shape: BoxShape.circle,
                        )
                      : null,
                  child: Icon(Icons.dashboard),
                ),
                label: 'Dashboard',
              ),
              BottomNavigationBarItem(
                icon: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  padding: _currentIndex == 1
                      ? EdgeInsets.all(8)
                      : EdgeInsets.all(0),
                  decoration: _currentIndex == 1
                      ? BoxDecoration(
                          color: Colors.blue.shade700,
                          shape: BoxShape.circle,
                        )
                      : null,
                  child: Icon(Icons.directions_walk),
                ),
                label: 'Steps',
              ),
              BottomNavigationBarItem(
                icon: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  padding: _currentIndex == 2
                      ? EdgeInsets.all(8)
                      : EdgeInsets.all(0),
                  decoration: _currentIndex == 2
                      ? BoxDecoration(
                          color: Colors.blue.shade700,
                          shape: BoxShape.circle,
                        )
                      : null,
                  child: Icon(Icons.fitness_center),
                ),
                label: 'Workout',
              ),
              BottomNavigationBarItem(
                icon: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  padding: _currentIndex == 3
                      ? EdgeInsets.all(8)
                      : EdgeInsets.all(0),
                  decoration: _currentIndex == 3
                      ? BoxDecoration(
                          color: Colors.blue.shade700,
                          shape: BoxShape.circle,
                        )
                      : null,
                  child: Icon(Icons.local_fire_department),
                ),
                label: 'Calories',
              ),

              BottomNavigationBarItem(
                icon: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  padding: _currentIndex == 4
                      ? EdgeInsets.all(8)
                      : EdgeInsets.all(0),
                  decoration: _currentIndex == 4
                      ? BoxDecoration(
                          color: Colors.blue.shade700,
                          shape: BoxShape.circle,
                        )
                      : null,
                  child: Icon(Icons.local_drink),
                ),
                label: 'Water Intake',
              ),
              BottomNavigationBarItem(
                icon: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  padding: _currentIndex == 5
                      ? EdgeInsets.all(8)
                      : EdgeInsets.all(0),
                  decoration: _currentIndex == 5
                      ? BoxDecoration(
                          color: Colors.blue.shade700,
                          shape: BoxShape.circle,
                        )
                      : null,
                  child: Icon(Icons.bedtime),
                ),
                label: 'Sleep',
              ),
            ],
            currentIndex: _currentIndex,
            selectedItemColor: Colors.white,
            unselectedItemColor: Colors.deepPurple,
            showUnselectedLabels: true,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ),
      ),
    );
  }
}
