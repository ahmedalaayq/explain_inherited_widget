import 'package:counter/counter_data.dart';
import 'package:flutter/material.dart';

class CounterDataWidget extends StatelessWidget {
  const CounterDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // inherited widget --> Widget Tree -->
    final data = CounterData.of(context);
    return Text(data?.count.toString() ?? "Counter Null", style: Theme.of(context).textTheme.headlineMedium);
  }
}
