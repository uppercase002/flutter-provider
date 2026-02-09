import 'package:flutter/material.dart';

enum CounterType {
  increment, decrement, reset;

  Icon getIcon() {
    switch(this) {
      case CounterType.increment: return Icon(Icons.exposure_plus_1);
      case CounterType.decrement: return Icon(Icons.exposure_minus_1);
      case CounterType.reset: return Icon(Icons.exposure_zero);
    }
  }
}