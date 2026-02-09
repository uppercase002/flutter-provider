import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/provider/color_provider.dart';
import 'package:provider_app/provider/counter_provider.dart';
import 'package:provider_app/provider/todo_provider.dart';
import 'package:provider_app/widgets/pages/counter_page.dart';
import 'package:provider_app/widgets/pages/tab_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterProvider()),
        ChangeNotifierProvider(create: (_) => ColorProvider()),
        ChangeNotifierProvider(create: (_) => TodoProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),

      home: TabPage(),
    );
  }
}
