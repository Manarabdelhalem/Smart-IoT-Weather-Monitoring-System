 import 'dart:ui';
 import 'package:flutter_animate/flutter_animate.dart';

import 'package:flutter/material.dart';
import 'package:iot/utils/app_color.dart';


class SensorCard extends StatelessWidget {
  const SensorCard({super.key, required this.title, required this.value, required this.icon, required this.color});

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        print("Go to $title details");
      },
      borderRadius: BorderRadius.circular(25),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColor.containerColor,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: color.withOpacity(0.2), width: 1.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value,
                    style: const TextStyle(
                        color: AppColor.headerTextColor,
                        fontSize: 20,
                        fontWeight: FontWeight.bold)),
                Text(title,
                    style: const TextStyle(color: AppColor.textColor, fontSize: 13)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}




 