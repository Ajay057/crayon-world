import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/coloring_state.dart';

class ColorPalette extends StatelessWidget {
  final List<Color> colors = [
    Colors.red, Colors.pink, Colors.purple, Colors.deepPurple,
    Colors.indigo, Colors.blue, Colors.lightBlue, Colors.cyan,
    Colors.teal, Colors.green, Colors.lightGreen, Colors.lime,
    Colors.yellow, Colors.amber, Colors.orange, Colors.deepOrange,
    Colors.brown, Colors.grey, Colors.blueGrey, Colors.black,
  ];

  const ColorPalette({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<ColoringState>(context);

    return Container(
      height: 90, // Slightly taller for animation
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: colors.length,
        itemBuilder: (context, index) {
          final color = colors[index];
          final isSelected = state.selectedColor == color;
          
          Widget colorCrayon = Container(
            margin: const EdgeInsets.symmetric(horizontal: 8),
            width: isSelected ? 65 : 50,
            height: isSelected ? 65 : 50,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 4,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          );

          if (isSelected) {
            colorCrayon = colorCrayon
                .animate(onPlay: (controller) => controller.repeat(reverse: true))
                .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.1, 1.1), duration: 500.ms, curve: Curves.easeInOut)
                .shake(hz: 2, offset: const Offset(2, 2));
          }

          return GestureDetector(
            onTap: () => state.setSelectedColor(color),
            child: colorCrayon,
          );
        },
      ),
    );
  }
}
