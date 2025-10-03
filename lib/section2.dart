// lib/section2.dart
import 'package:flutter/material.dart';

/// ----------------------
/// Task 1: Counter App (Increment Only)
/// ----------------------
class Task1Counter extends StatefulWidget {
  const Task1Counter({super.key});

  @override
  State<Task1Counter> createState() => _Task1CounterState();
}

class _Task1CounterState extends State<Task1Counter> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 1: Counter")),
      body: Center(
        child: Text(
          'Count: $_counter',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// ----------------------
/// Task 2: Counter App (Increment + Decrement)
/// ----------------------
class Task2Counter extends StatefulWidget {
  const Task2Counter({super.key});

  @override
  State<Task2Counter> createState() => _Task2CounterState();
}

class _Task2CounterState extends State<Task2Counter> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() => _counter++);
  }

  void _decrementCounter() {
    setState(() => _counter--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 2: Counter + Decrement")),
      body: Center(
        child: Text(
          'Count: $_counter',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _decrementCounter,
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: _incrementCounter,
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

/// ----------------------
/// Task 3: Visibility Toggle
/// ----------------------
class Task3VisibilityToggle extends StatefulWidget {
  const Task3VisibilityToggle({super.key});

  @override
  State<Task3VisibilityToggle> createState() => _Task3VisibilityToggleState();
}

class _Task3VisibilityToggleState extends State<Task3VisibilityToggle> {
  bool _isVisible = true;

  void _toggleVisibility() {
    setState(() {
      _isVisible = !_isVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 3: Visibility Toggle")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isVisible) const Text("Hello, I am visible!"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _toggleVisibility,
              child: const Text("Toggle Visibility"),
            ),
          ],
        ),
      ),
    );
  }
}

/// ----------------------
/// Task 4: Dynamic List with TextField
/// ----------------------
class Task4DynamicList extends StatefulWidget {
  const Task4DynamicList({super.key});

  @override
  State<Task4DynamicList> createState() => _Task4DynamicListState();
}

class _Task4DynamicListState extends State<Task4DynamicList> {
  final List<String> _items = [];
  final TextEditingController _controller = TextEditingController();

  void _addItem() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _items.add(_controller.text.trim());
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 4: Dynamic List")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(labelText: "Enter item"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _addItem, child: const Text("Add")),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _items.length,
                itemBuilder: (_, index) => ListTile(
                  title: Text(_items[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ----------------------
/// Task 5: Color Box
/// ----------------------
class Task5ColorBox extends StatefulWidget {
  const Task5ColorBox({super.key});

  @override
  State<Task5ColorBox> createState() => _Task5ColorBoxState();
}

class _Task5ColorBoxState extends State<Task5ColorBox> {
  Color _boxColor = Colors.grey;

  void _changeColor(Color color) {
    setState(() {
      _boxColor = color;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 5: Color Box")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 200,
              width: 200,
              color: _boxColor,
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.red),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text("Red"),
                ),
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.green),
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text("Green"),
                ),
                ElevatedButton(
                  onPressed: () => _changeColor(Colors.blue),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text("Blue"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
