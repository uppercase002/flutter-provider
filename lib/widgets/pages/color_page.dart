import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/provider/color_provider.dart';
import 'package:provider_app/widgets/color_cycle.dart';

class ColorPage extends StatelessWidget {
  ColorPage({super.key});

  List<MaterialColor> colors = Colors.primaries;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            mainAxisSize: .max,
            mainAxisAlignment: .spaceEvenly,
            children: [
              Text("Couleur actuelle: "),
              ColorCycle(color: context.watch<ColorProvider>().color),
            ],
          ),
          Divider(),
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                return ColorCycle(color: colors[index]);
              },
              itemCount: colors.length,
            ),
          ),
        ],
      ),
    );
  }
}
