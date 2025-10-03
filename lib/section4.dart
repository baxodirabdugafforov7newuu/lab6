// section4.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// -------------------------
/// Task 1 (Solution Included)
/// Counter with Provider
/// -------------------------

class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Provider Counter")),
      body: Center(
        child: Consumer<CounterModel>(
          builder: (context, counter, child) => Text(
            "Count: ${counter.count}",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<CounterModel>(context, listen: false).increment();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

/// -------------------------
/// Task 2 (Easy)
/// UserModel with username update
/// -------------------------

class UserModel extends ChangeNotifier {
  String _username = "Guest";
  String get username => _username;

  void makeAdmin() {
    _username = "Admin";
    notifyListeners();
  }
}

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("User Model Example")),
      body: Center(
        child: Consumer<UserModel>(
          builder: (context, user, _) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Username: ${user.username}",
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Provider.of<UserModel>(context, listen: false).makeAdmin();
                },
                child: const Text("Make Admin"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// -------------------------
/// Task 3 (Easy)
/// Extended Counter with decrement & reset
/// -------------------------

class ExtendedCounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class ExtendedCounterScreen extends StatelessWidget {
  const ExtendedCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Extended Counter")),
      body: Center(
        child: Consumer<ExtendedCounterModel>(
          builder: (context, counter, _) => Text(
            "Count: ${counter.count}",
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () =>
                Provider.of<ExtendedCounterModel>(context, listen: false)
                    .decrement(),
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () =>
                Provider.of<ExtendedCounterModel>(context, listen: false)
                    .reset(),
            child: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: () =>
                Provider.of<ExtendedCounterModel>(context, listen: false)
                    .increment(),
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

/// -------------------------
/// Task 4 (Medium)
/// Theme switcher using Provider
/// -------------------------

class ThemeModel extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }
}

class ThemeSwitcherApp extends StatelessWidget {
  const ThemeSwitcherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, themeModel, _) => MaterialApp(
        theme: themeModel.isDarkMode ? ThemeData.dark() : ThemeData.light(),
        home: Scaffold(
          appBar: AppBar(title: const Text("Theme Switcher")),
          body: Center(
            child: SwitchListTile(
              title: const Text("Dark Mode"),
              value: themeModel.isDarkMode,
              onChanged: themeModel.toggleTheme,
            ),
          ),
        ),
      ),
    );
  }
}

/// -------------------------
/// Task 5 (Medium)
/// Todo List with Provider
/// -------------------------

class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];
  List<String> get tasks => List.unmodifiable(_tasks);

  void addTask(String task) {
    if (task.isNotEmpty) {
      _tasks.add(task);
      notifyListeners();
    }
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}

class TodoListScreen extends StatelessWidget {
  TodoListScreen({super.key});
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo List")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Enter task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    Provider.of<TodoListModel>(context, listen: false)
                        .addTask(_controller.text);
                    _controller.clear();
                  },
                  child: const Text("Add"),
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<TodoListModel>(
              builder: (context, todoList, _) => ListView.builder(
                itemCount: todoList.tasks.length,
                itemBuilder: (context, index) => ListTile(
                  title: Text(todoList.tasks[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () =>
                        Provider.of<TodoListModel>(context, listen: false)
                            .removeTask(index),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
