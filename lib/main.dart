// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Sections
import 'section1.dart';
import 'section2.dart';
import 'section3.dart';
import 'section4.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Section 1
      // home: Task1Demo(),
      // home: Task2Demo(),
      // home: Task3Demo(),
      // home: Task4Demo(),
      // home: Task5Demo(),

      // Section 2
      // home: Task1Counter(),
      // home: Task2Counter(),
      // home: Task3VisibilityToggle(),
      // home: Task4DynamicList(),
      // home: Task5ColorBox(),

      // Section 3
      // home: Task1SwitchManager(),
      // home: Task2GreetingManager(),
      // home: Task3TemperatureConverter(),
      // home: Task4SurveyApp(),
      // home: Task5Grandparent(),

      // Section 4 (Provider)
      // wrap with ChangeNotifierProvider!
      // home: ChangeNotifierProvider(
      //   create: (_) => CounterModel(),
      //   child: CounterScreen(),
      // ),

      // home: ChangeNotifierProvider(
      //   create: (_) => UserModel(),
      //   child: UserScreen(),
      // ),

      // home: ChangeNotifierProvider(
      //   create: (_) => ExtendedCounterModel(),
      //   child: ExtendedCounterScreen(),
      // ),

      // home: ChangeNotifierProvider(
      //   create: (_) => ThemeModel(),
      //   child: ThemeSwitcherApp(),
      // ),

      home: ChangeNotifierProvider(
        create: (_) => TodoListModel(),
        child: TodoListScreen(),
      ),
    );
  }
}
