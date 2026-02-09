import 'package:flutter/material.dart';

class TodoProvider with ChangeNotifier {
  List<String> todos = [];
  TextEditingController controller = TextEditingController();

  void add() {
    if(controller.text != "") todos.add(controller.text);

    controller.text = "";

    notifyListeners();
  }

  void remove(String value) {
    todos.remove(value);

    notifyListeners();
  }
}