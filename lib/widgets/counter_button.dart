import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/models/counter_type.dart';
import 'package:provider_app/provider/counter_provider.dart';

class CounterButton extends StatelessWidget {
  final CounterType type;

  const CounterButton({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: (() => handleAction(context)),
      heroTag: type,
      child: type.getIcon(),
    );
  }

  void handleAction(BuildContext context) {
    switch (type) {
      case CounterType.decrement:
        context.read<CounterProvider>().decrement();
        break;
      case CounterType.reset:
        context.read<CounterProvider>().reset();
        break;
      case CounterType.increment:
        context.read<CounterProvider>().increment();
        break;
    }
  }
}
