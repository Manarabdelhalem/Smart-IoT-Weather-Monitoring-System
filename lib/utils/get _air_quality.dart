import 'package:flutter/material.dart';
String getAirQuality(double temp, double humidity) {
  
  if (temp > 35 || humidity > 80) {
    return "Poor";
  } else if (temp > 30 || humidity > 70) {
    return "Fair";
  } else {
    return "Clean";
  }
}

Color getAirColor(String quality) {
  switch (quality) {
    case "Poor": return Colors.red;
    case "Fair": return Colors.orange;
    default: return Colors.green;
  }
}