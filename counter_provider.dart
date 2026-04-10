
import 'package:counter/counter_data.dart';
import 'package:flutter/material.dart';

class CounterProvider extends StatefulWidget {
  const CounterProvider({super.key, required this.child});
  final Widget child;

  @override
  State<CounterProvider> createState() => _CounterProviderState();
}

class _CounterProviderState extends State<CounterProvider> {
  int counter = 0;

  void _incrementCounter() {
    setState(() {
      counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      counter > 0 ? counter-- : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CounterData(
      count: counter,
      incrementCounter: _incrementCounter,
      decrementCounter: _decrementCounter,
      child: widget.child,
    );
  }
}
