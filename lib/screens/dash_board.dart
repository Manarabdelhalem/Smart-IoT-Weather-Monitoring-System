
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iot/utils/app_color.dart';
import 'package:iot/utils/get%20_air_quality.dart';
import 'package:iot/widgets/animated_card_widget.dart';
class DashboardView extends StatelessWidget {
 
  final Map<dynamic, dynamic> data;
  const DashboardView({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final double tempValue = double.tryParse(data['temperature']?.toString() ?? '0') ?? 0;
  final double humValue = double.tryParse(data['humidity']?.toString() ?? '0') ?? 0;

  // استدعاء الفانكشن
  final String airQuality = getAirQuality(tempValue, humValue);
  final Color airColor = getAirColor(airQuality);
    final rawTemp = data['temperature'];
  String tempDisplay = "--";
  
  if (rawTemp != null) {
   
    tempDisplay = double.parse(rawTemp.toString()).toStringAsFixed(1);
  }

  final humidity = data['humidity']?.toString() ?? '--';
  final light = data['light']?.toString() ?? '--';
   final temp = data?['temperature']?.toString().split( '.') ?? '--';
  
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          
          
          _buildMainHeader(tempDisplay)
              .animate()
              .fadeIn(duration: 600.ms)
              .slideY(begin: -0.2, end: 0, curve: Curves.easeOutQuad),
          
          const SizedBox(height: 40),
          
          
          const Text(
            "Sensors Dashboard",
            style: TextStyle(
              color: AppColor.headerTextColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn(delay: 300.ms, duration: 400.ms),
          
          const SizedBox(height: 15),
          
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1.1,
            children: [
             
                AnimatedCardWidget(index: 0, title: "Temperature", value: "$tempDisplay°C", icon: Icons.thermostat,
                 color: (double.tryParse(tempDisplay) ?? 0) > 30
      ? Colors.red 
      : Colors.orange,

                 ),
                AnimatedCardWidget(index: 1, title: "Humidity", value: "$humidity%", icon: Icons.water_drop, color: Colors.blue),
                AnimatedCardWidget(index: 2, title: "Sunlight", value: "$light", icon: Icons.wb_sunny, color: Colors.amber),
                AnimatedCardWidget(index: 3, title: "Air Quality", value: airQuality, icon: Icons.air, color: airColor),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // الـ Widget الأصلي للهيدر
  Widget _buildMainHeader(String tempValue) {
    return Center(
      child: Column(
        children: [
          Icon(
  (double.tryParse(tempValue) ?? 0) > 30
      ? Icons.warning_amber_rounded 
      : Icons.wb_cloudy_outlined, 
  size: 80, 
  color: (double.tryParse(tempValue) ?? 0) > 30 ? Colors.red : AppColor.buttonColor
)
              .animate(onPlay: (controller) => controller.repeat(reverse: true))
              .scale(begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 2.seconds, curve: Curves.easeInOut),
          
          const SizedBox(height: 10),
           Text(
            "$tempValue°C",
            style: TextStyle(color: AppColor.headerTextColor, fontSize: 48, fontWeight: FontWeight.w200),
          ),
          Text(
            "Cairo, Egypt",
            style: TextStyle(color: AppColor.textColor.withOpacity(0.7), fontSize: 16),
          ),
        ],
      ),
    );
  }

}