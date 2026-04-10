import 'dart:developer';

import 'package:flutter/material.dart';

class CounterData extends InheritedWidget {
  final int count;
  final VoidCallback incrementCounter, decrementCounter;

  const CounterData({
    super.key,
    required super.child,
    required this.count,
    required this.incrementCounter,
    required this.decrementCounter,
  });

  static CounterData? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<CounterData>();

  @override
  bool updateShouldNotify(covariant CounterData oldWidget) {
    log('---------------------\n');
    log('oldWidget.count: ${oldWidget.count}');
    log('updated count: $count');
    log('---------------------\n');
    return oldWidget.count != count;
  }
}
