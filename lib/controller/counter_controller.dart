import 'package:flutter/material.dart';

class CounterController extends ChangeNotifier {
  int counter = 0;

  void incrementCounter() {
    counter++;
    notifyListeners();
  }

  void decrementCounter() {
    counter > 0 ? counter-- : null;
    notifyListeners();
  }
}
