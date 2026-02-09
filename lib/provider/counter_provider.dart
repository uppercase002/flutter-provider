import 'package:flutter/material.dart';

class CounterProvider with ChangeNotifier {

  int count = 0;

  void increment() {
    count++;
    // permet de notifier tout les ecrans qui ecoutent
    notifyListeners();
  }

  void decrement() {
    count--;
    notifyListeners();
  }

  void reset() {
    count = 0;
    notifyListeners();
  }
}