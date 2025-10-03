// lib/section1.dart
import 'package:flutter/material.dart';

/// ----------------------
/// Task 1
/// ----------------------
class Task1 extends StatelessWidget {
  const Task1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 1: Profile Cards")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          StaticProfileCard(),
          SizedBox(height: 20),
          InteractiveProfileCard(),
        ],
      ),
    );
  }
}

class StaticProfileCard extends StatelessWidget {
  const StaticProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('John Doe'),
        subtitle: Text('john.doe@email.com'),
      ),
    );
  }
}

class InteractiveProfileCard extends StatefulWidget {
  const InteractiveProfileCard({super.key});

  @override
  State<InteractiveProfileCard> createState() => _InteractiveProfileCardState();
}

class _InteractiveProfileCardState extends State<InteractiveProfileCard> {
  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('Jane Smith'),
        subtitle: Text('jane.smith@email.com'),
      ),
    );
  }
}

// Task 2
//
class Task2 extends StatelessWidget {
  const Task2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 2: Product Card")),
      body: const Center(
        child: ProductCard(productName: "Laptop", price: 1299.99),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(20),
      child: ListTile(
        leading: const Icon(Icons.shopping_cart),
        title: Text(productName),
        subtitle: Text("\$${price.toStringAsFixed(2)}"),
      ),
    );
  }
}

// Task 3
//
class Task3 extends StatelessWidget {
  const Task3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 3: Like Button")),
      body: const Center(child: LikeButtonStatic()),
    );
  }
}

class LikeButtonStatic extends StatefulWidget {
  const LikeButtonStatic({super.key});

  @override
  State<LikeButtonStatic> createState() => _LikeButtonStaticState();
}

class _LikeButtonStaticState extends State<LikeButtonStatic> {
  bool _isLiked = false; // not toggled yet

  @override
  Widget build(BuildContext context) {
    return Icon(
      _isLiked ? Icons.favorite : Icons.favorite_border,
      color: Colors.red,
      size: 40,
    );
  }
}

// Task 4

class Task4 extends StatelessWidget {
  const Task4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 4: Interactive Like Button")),
      body: const Center(child: LikeButtonInteractive()),
    );
  }
}

class LikeButtonInteractive extends StatefulWidget {
  const LikeButtonInteractive({super.key});

  @override
  State<LikeButtonInteractive> createState() => _LikeButtonInteractiveState();
}

class _LikeButtonInteractiveState extends State<LikeButtonInteractive> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: Colors.red,
        size: 40,
      ),
      onPressed: () {
        setState(() {
          _isLiked = !_isLiked;
        });
      },
    );
  }
}

// Task 5
//
class Task5 extends StatefulWidget {
  const Task5({super.key});

  @override
  State<Task5Demo> createState() => _Task5DemoState();
}

class _Task5DemoState extends State<Task5Demo> {
  String _userName = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 5: TextFormField Demo")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: "Enter your name"),
              onChanged: (value) {
                setState(() {
                  _userName = value;
                });
              },
            ),
            const SizedBox(height: 20),
            Text("Hello, $_userName"),
          ],
        ),
      ),
    );
  }
}
