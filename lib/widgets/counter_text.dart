import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/provider/counter_provider.dart';

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    final String string = context.watch<CounterProvider>().count.toString();

    return Text(
      string,
      style: TextStyle(color: Colors.teal, fontWeight: .bold, fontSize: 30),
    );
  }
}
