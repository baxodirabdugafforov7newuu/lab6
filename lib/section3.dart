// lib/section3.dart
import 'package:flutter/material.dart';

/// ----------------------
/// Task 1: Switch Manager (Parent + Child Switch)
/// ----------------------
class Task1SwitchManager extends StatefulWidget {
  const Task1SwitchManager({super.key});

  @override
  State<Task1SwitchManager> createState() => _Task1SwitchManagerState();
}

class _Task1SwitchManagerState extends State<Task1SwitchManager> {
  bool _isActive = false;

  void _handleSwitchChanged(bool newValue) {
    setState(() {
      _isActive = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 1: Switch Manager")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("The Switch is: ${_isActive ? "ON" : "OFF"}"),
            InteractiveSwitch(
              isActive: _isActive,
              onChanged: _handleSwitchChanged,
            ),
          ],
        ),
      ),
    );
  }
}

// Child widget for Task 1
class InteractiveSwitch extends StatelessWidget {
  final bool isActive;
  final ValueChanged<bool> onChanged;

  const InteractiveSwitch({
    super.key,
    required this.isActive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: isActive,
      onChanged: onChanged,
    );
  }
}

/// ----------------------
/// Task 2: Greeting with Name
/// ----------------------
class Task2GreetingManager extends StatefulWidget {
  const Task2GreetingManager({super.key});

  @override
  State<Task2GreetingManager> createState() => _Task2GreetingManagerState();
}

class _Task2GreetingManagerState extends State<Task2GreetingManager> {
  String _name = "Guest";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 2: Greeting")),
      body: Center(
        child: Greeting(name: _name),
      ),
    );
  }
}

class Greeting extends StatelessWidget {
  final String name;

  const Greeting({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text("Hello, $name", style: const TextStyle(fontSize: 24));
  }
}

/// ----------------------
/// Task 3: Temperature Converter
/// ----------------------
class Task3TemperatureConverter extends StatefulWidget {
  const Task3TemperatureConverter({super.key});

  @override
  State<Task3TemperatureConverter> createState() =>
      _Task3TemperatureConverterState();
}

class _Task3TemperatureConverterState extends State<Task3TemperatureConverter> {
  double _celsius = 0.0;

  void _updateCelsius(String value) {
    setState(() {
      _celsius = double.tryParse(value) ?? 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 3: Temperature Converter")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CelsiusInput(onCelsiusChanged: _updateCelsius),
            const SizedBox(height: 20),
            FahrenheitDisplay(celsius: _celsius),
          ],
        ),
      ),
    );
  }
}

class CelsiusInput extends StatelessWidget {
  final ValueChanged<String> onCelsiusChanged;

  const CelsiusInput({super.key, required this.onCelsiusChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(labelText: "Enter Celsius"),
      onChanged: onCelsiusChanged,
    );
  }
}

class FahrenheitDisplay extends StatelessWidget {
  final double celsius;

  const FahrenheitDisplay({super.key, required this.celsius});

  @override
  Widget build(BuildContext context) {
    final double fahrenheit = celsius * 9 / 5 + 32;
    return Text(
      "Fahrenheit: ${fahrenheit.toStringAsFixed(1)} °F",
      style: const TextStyle(fontSize: 20),
    );
  }
}

/// ----------------------
/// Task 4: Survey App with Slider
/// ----------------------
class Task4SurveyApp extends StatefulWidget {
  const Task4SurveyApp({super.key});

  @override
  State<Task4SurveyApp> createState() => _Task4SurveyAppState();
}

class _Task4SurveyAppState extends State<Task4SurveyApp> {
  double _satisfaction = 5.0;

  String get _message {
    if (_satisfaction < 3) return "Awful";
    if (_satisfaction < 7) return "Okay";
    return "Great!";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 4: Survey App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Slider(
              value: _satisfaction,
              min: 0,
              max: 10,
              divisions: 10,
              label: _satisfaction.toString(),
              onChanged: (value) {
                setState(() {
                  _satisfaction = value;
                });
              },
            ),
            Text("Satisfaction: $_satisfaction"),
            Text("Message: $_message", style: const TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }
}

/// ----------------------
/// Task 5: Prop Drilling (Grandparent → Parent → Child)
/// ----------------------
class Task5Grandparent extends StatefulWidget {
  const Task5Grandparent({super.key});

  @override
  State<Task5Grandparent> createState() => _Task5GrandparentState();
}

class _Task5GrandparentState extends State<Task5Grandparent> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 5: Prop Drilling")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Grandparent Counter: $_counter",
                style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ParentWidget(counter: _counter, onIncrement: _increment),
          ],
        ),
      ),
    );
  }
}

class ParentWidget extends StatelessWidget {
  final int counter;
  final VoidCallback onIncrement;

  const ParentWidget(
      {super.key, required this.counter, required this.onIncrement});

  @override
  Widget build(BuildContext context) {
    return ChildWidget(onIncrement: onIncrement);
  }
}

class ChildWidget extends StatelessWidget {
  final VoidCallback onIncrement;

  const ChildWidget({super.key, required this.onIncrement});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onIncrement,
      child: const Text("Increment from Child"),
    );
  }
}
