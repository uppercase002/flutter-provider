import 'package:flutter/material.dart';
import 'package:provider_app/widgets/pages/color_page.dart';
import 'package:provider_app/widgets/pages/counter_page.dart';
import 'package:provider_app/widgets/pages/todo_list.dart';

class TabPage extends StatelessWidget {
  TabPage({super.key});

  static List<Icon> icons = [
    Icon(Icons.numbers),
    Icon(Icons.palette),
    Icon(Icons.list),
  ];

  List<Tab> tabs = icons.map((icon) => Tab(icon: icon)).toList();

  TabBar tabBar() => TabBar(tabs: tabs);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: icons.length,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Apprendre les providers"),
          centerTitle: true,
          bottom: TabBar(tabs: tabs),
        ),
        body: TabBarView(
          children: [CounterPage(), ColorPage(), TodoList()],
        ),
      ),
    );
  }
}
