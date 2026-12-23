import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iot/widgets/sensor_card.dart';

class AnimatedCardWidget extends StatelessWidget {
  final int index;
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const AnimatedCardWidget({
    super.key,
    required this.index,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final delay = (index * 150).ms;

    return SensorCard(
      title: title,
      value: value,
      icon: icon,
      color: color,
    )
        .animate()
        .fadeIn(
          delay: delay,
          duration: 500.ms,
        )
        .slideY(
          begin: 0.2,
          end: 0,
          delay: delay,
          duration: 500.ms,
          curve: Curves.easeOutBack,
        )
        .scaleXY(
          begin: 0.8,
          end: 1,
          delay: delay,
          duration: 500.ms,
          curve: Curves.easeOutBack,
        );
  }
}