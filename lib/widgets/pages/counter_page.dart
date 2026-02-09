import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/models/counter_type.dart';
import 'package:provider_app/provider/counter_provider.dart';
import 'package:provider_app/widgets/counter_button.dart';
import 'package:provider_app/widgets/counter_text.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: .spaceEvenly,
        children: [
          const Text(
            'Valeur actuelle de notre variable est:',
            style: TextStyle(fontSize: 20, fontWeight: .bold, overflow: .ellipsis),
          ),
          CounterText(),
          Row(
            mainAxisAlignment: .spaceEvenly,
            children: [
              CounterButton(type: CounterType.decrement),
              CounterButton(type: CounterType.reset),
              CounterButton(type: CounterType.increment),
            ],
          ),
        ],
      ),
    );
  }
}
