import 'package:flutter/material.dart';

enum CounterType { increment, decrement }

class HomeController with ChangeNotifier {
  int counter = 0;

  String? userName, password;

  void handleSubmit({required String userName, required String password}) {
    this.userName = userName;
    this.password = password;
    notifyListeners();
  }

  void performCounterAction({required CounterType type}) {
    if (type == .increment) {
      counter++;
    } else {
      counter > 0 ? counter-- : null;
    }
    notifyListeners();
  }
}
