import 'package:counter/counter_data.dart';
import 'package:flutter/material.dart';

class CounterDataWidget2 extends StatelessWidget {
  const CounterDataWidget2({super.key});

  @override
  Widget build(BuildContext context) {
        final CounterData? data = context.dependOnInheritedWidgetOfExactType<CounterData>();

    return Text(data?.count.toString() ?? "", style: Theme.of(context).textTheme.headlineMedium);
  }
}

