import 'package:counter/counter_data.dart';
import 'package:flutter/material.dart';

class CounterDataWidget3 extends StatelessWidget {
  const CounterDataWidget3({super.key});

  @override
  Widget build(BuildContext context) {
    final CounterData? data = context.dependOnInheritedWidgetOfExactType<CounterData>();

    return Text(
      data?.count.toString() ?? "",
      style: Theme.of(context).textTheme.headlineMedium,
    );
  }
}
