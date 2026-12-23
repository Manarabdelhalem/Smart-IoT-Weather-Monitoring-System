import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iot/utils/app_color.dart';
import 'package:iot/widgets/Animated_control_card_widget.dart';

class ControlView extends StatefulWidget {
  Map<dynamic, dynamic>? data;
   ControlView({super.key, this.data});

  @override
  State<ControlView> createState() => _ControlViewState();
}
class _ControlViewState extends State<ControlView> {
  bool isAutoMode = true; 
  bool isLedOn = false;   

  @override
  void initState() {
    super.initState();
    // ضبط الحالة الأولية من البيانات القادمة
    if (widget.data != null) {
      isLedOn = widget.data!['led'] == true;
      // إذا كان عندك قيمة للـ autoMode في الفايربيز ممكن تجيبها برضه
      isAutoMode = widget.data!['autoMode'] ?? true;
    }
  }

  // تحديث الواجهة لو البيانات اتغيرت في الفايربيز والتطبيق مفتوح
  @override
  void didUpdateWidget(covariant ControlView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.data != null && widget.data!['led'] != null) {
      setState(() {
        isLedOn = widget.data!['led'] == true;
      });
    }
  }

  // ميثود لتحديث الفايربيز عند الضغط
  void _updateFirebaseLed(bool newValue) {
    FirebaseDatabase.instance.ref('led').set(newValue);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
                    const Text(
            "System Automation",
            style: TextStyle(
              color: AppColor.headerTextColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ).animate().fadeIn().slideX(),
          
          const SizedBox(height: 10),
          Text(
            "Decide how your devices should behave",
            style: TextStyle(color: AppColor.textColor.withOpacity(0.7)),
          ),

          const SizedBox(height: 30),
          const SizedBox(height: 20),
     
          AnimatedControlCardWidget(
            isAutoMode: isAutoMode,
            isLedOn: isLedOn, 
           onAutoModeChanged: (value) {
  setState(() {
    isAutoMode = value;
  });
  // ضروري جداً نحدث الفايربيز عشان الـ ESP32 يحس بالتغيير
  FirebaseDatabase.instance.ref('autoMode').set(value);
  
  // اختياري: لو قفلتي الأوتو، ممكن تطفي الليد تلقائياً كبداية
  if (value == false) {
    _updateFirebaseLed(false);
  }
},
            onLedToggle: () {
              // عند الضغط يدوياً: نغير الحالة محلياً ونرسلها للفايربيز
              bool newState = !isLedOn;
              setState(() {
                isLedOn = newState;
              });
              _updateFirebaseLed(newState);
            },
          ),

          const SizedBox(height: 30),
          
        const Text(
            "Connection Status",
            style: TextStyle(color: AppColor.headerTextColor, fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          _buildStatusRow("ESP32 Device", "Connected", Colors.green),
          _buildStatusRow("Firebase Cloud", "Synced", Colors.green),
          _buildStatusRow("Sensor Refresh Rate", "2.5 sec", Colors.blue),
        ],
      ),
    );
  }

  Widget _buildStatusRow(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColor.textColor)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

