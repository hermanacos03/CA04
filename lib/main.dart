import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Stateful Lab',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  @override
  _CounterWidgetState createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  int _counter = 0;

  void checkForHundred() {
    if (_counter == 100) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Cartman!'),
          action: SnackBarAction(
            label: 'Kenny',
            onPressed: () {},
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _incrementCounter() {
    setState(() => _counter++);
    checkForHundred();
  }

  void _decrementCounter() => setState(() => _counter--);

  void setzero() => setState(() => _counter = 0);

  Color get counterColor {
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Interactive Counter')),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Container(
              color: Colors.blue.shade100,
              padding: const EdgeInsets.all(20),
              child: Text(
                '$_counter',
                style: TextStyle(fontSize: 50.0, color: counterColor),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: _incrementCounter, child: const Text('+1')),
          ElevatedButton(
              onPressed: _counter == 0 ? null : _decrementCounter,
              child: const Text('-1')),
          ElevatedButton(onPressed: setzero, child: const Text('reset')),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter a number',
              ),
              onSubmitted: (String value) {
                final int? n = int.tryParse(value);
                if (n == null) return;
                setState(() => _counter = n.clamp(0, 100));
                checkForHundred();
              },
            ),
          ),
          Slider(
            min: 0,
            max: 100,
            value: _counter.toDouble(),
            onChanged: (double value) {
              setState(() => _counter = value.toInt());
              checkForHundred();
            },
          ),
        ],
      ),
    );
  }
}
