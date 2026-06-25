import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;
  final String _key = 'counter_value';

  @override
  void initState() {
    super.initState();
    _loadCounter(); // Load saved value when screen starts
  }

  // READ from SharedPreferences
  Future<void> _loadCounter() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _counter = prefs.getInt(_key) ?? 0; // default to 0 if nothing saved
    });
  }

  // WRITE to SharedPreferences
  Future<void> _saveCounter() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_key, _counter);
  }

  void _increment() {
    setState(() => _counter++);
    _saveCounter();
  }

  void _decrement() {
    setState(() => _counter--);
    _saveCounter();
  }

  void _reset() {
    setState(() => _counter = 0);
    _saveCounter();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reset',
            onPressed: _reset,
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              'Counter Value',
              style: TextStyle(fontSize: 20, color: Colors.grey),
            ),
            const SizedBox(height: 12),

            // Counter display
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
              decoration: BoxDecoration(
                color: Colors.indigo.shade50,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.indigo.shade200),
              ),
              child: Text(
                '$_counter',
                style: const TextStyle(
                  fontSize: 72,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ),
            const SizedBox(height: 12),

            const Text(
              'Value is saved automatically',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 40),

            // Increment / Decrement buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Decrement
                FloatingActionButton(
                  heroTag: 'decrement',
                  onPressed: _decrement,
                  backgroundColor: Colors.red.shade400,
                  child: const Icon(Icons.remove),
                ),
                const SizedBox(width: 40),
                // Increment
                FloatingActionButton(
                  heroTag: 'increment',
                  onPressed: _increment,
                  backgroundColor: Colors.green.shade400,
                  child: const Icon(Icons.add),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}