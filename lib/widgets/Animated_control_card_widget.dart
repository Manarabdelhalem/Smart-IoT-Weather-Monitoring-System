
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iot/utils/app_color.dart'; 

class AnimatedControlCardWidget extends StatelessWidget {
  final bool isAutoMode;
  final bool isLedOn;
  final VoidCallback onLedToggle;
  final Function(bool) onAutoModeChanged;

  const AnimatedControlCardWidget({
    super.key,
    required this.isAutoMode,
    required this.isLedOn,
    required this.onLedToggle,
    required this.onAutoModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 1. Auto Mode Card
        _buildCustomCard(
          title: "Auto Mode",
          subtitle: "LED follows the light sensor (LDR) automatically",
          icon: Icons.auto_awesome,
          color: Colors.purple,
          trailing: Switch(
            value: isAutoMode,
            activeColor: Colors.purple,
            onChanged: onAutoModeChanged,
          ),
        ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.2),

        const SizedBox(height: 20),

        // 2. Manual Control Card
        AnimatedOpacity(
          opacity: isAutoMode ? 0.5 : 1.0,
          duration: const Duration(milliseconds: 300),
          child: AbsorbPointer(
            absorbing: isAutoMode,
            child: _buildCustomCard(
              title: "Manual LED Control",
              subtitle: isAutoMode
                  ? "Disable Auto Mode to control manually"
                  : "Tap to toggle the LED status",
              icon: Icons.lightbulb,
              color: Colors.amber,
              trailing: GestureDetector(
                onTap: onLedToggle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 60,
                  height: 30,
                  decoration: BoxDecoration(
                    color: isLedOn ? Colors.amber : Colors.grey.shade800,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: isLedOn
                        ? [
                            BoxShadow(
                              color: Colors.amber.withOpacity(0.6),
                              blurRadius: 12,
                              spreadRadius: 2,
                            )
                          ]
                        : [],
                  ),
                  child: Center(
                    child: Text(
                      isLedOn ? "ON" : "OFF",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ).animate().fadeIn(delay: 200.ms).slideX(begin: 0.2),
      ],
    );
  }

  Widget _buildCustomCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget trailing,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColor.containerColor, 
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColor.headerTextColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: AppColor.textColor.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}