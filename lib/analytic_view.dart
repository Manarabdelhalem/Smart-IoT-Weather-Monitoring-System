// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:iot/utils/app_color.dart';

// class AnalyticsView extends StatefulWidget {
//   final Map<dynamic, dynamic>? data; 
//   const AnalyticsView({super.key, this.data});

//   @override
//   State<AnalyticsView> createState() => _AnalyticsViewState();
// }

// class _AnalyticsViewState extends State<AnalyticsView> {
//   // قائمة لتخزين آخر 10 قراءات لرسمها
//   List<double> tempHistory = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

//   @override
//   void didUpdateWidget(covariant AnalyticsView oldWidget) {
//     super.didUpdateWidget(oldWidget);
    
//     // فحص إذا كانت هناك بيانات جديدة لدرجة الحرارة
//     if (widget.data != null && widget.data!['temperature'] != null) {
//       double currentTemp = double.tryParse(widget.data!['temperature'].toString()) ?? 0.0;
      
//       // نحدث القائمة فقط إذا تغيرت القيمة لضمان شكل الجراف
//       if (tempHistory.last != currentTemp) {
//         setState(() {
//           tempHistory.add(currentTemp);
//           if (tempHistory.length > 10) {
//             tempHistory.removeAt(0); // نحتفظ بآخر 10 نقاط فقط
//           }
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // حساب الإحصائيات من القائمة الحالية
//     double maxTemp = tempHistory.reduce((a, b) => a > b ? a : b);
//     // حساب المين بشرط تجاهل الأصفار في البداية
//     List<double> activeHistory = tempHistory.where((t) => t > 0).toList();
//     double minTemp = activeHistory.isEmpty ? 0 : activeHistory.reduce((a, b) => a < b ? a : b);
//     double avgTemp = activeHistory.isEmpty ? 0 : activeHistory.reduce((a, b) => a + b) / activeHistory.length;

//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Data Analytics",
//             style: TextStyle(color: AppColor.headerTextColor, fontSize: 24, fontWeight: FontWeight.bold),
//           ).animate().fadeIn().slideX(),
          
//           const SizedBox(height: 5),
//           Text(
//             "Real-time temperature tracking",
//             style: TextStyle(color: AppColor.textColor.withOpacity(0.7)),
//           ),

//           const SizedBox(height: 30),

//           // كارد الجراف المحدث
//           Container(
//             height: 300,
//             width: double.infinity,
//             padding: const EdgeInsets.only(right: 20, top: 20, bottom: 10, left: 10),
//             decoration: BoxDecoration(
//               color: AppColor.containerColor,
//               borderRadius: BorderRadius.circular(25),
//               border: Border.all(color: Colors.orange.withOpacity(0.2)),
//             ),
//             child: LineChart(
//               mainData(),
//             ),
//           ).animate().scale(delay: 200.ms, duration: 500.ms, curve: Curves.easeOutBack),

//           const SizedBox(height: 30),

//           // قسم الإحصائيات الحقيقية
//           const Text(
//             "Live Highlights",
//             style: TextStyle(color: AppColor.headerTextColor, fontSize: 20, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 15),
          
//           Row(
//             children: [
//               _buildStatItem("Max", "${maxTemp.toStringAsFixed(1)}°C", Icons.arrow_upward, Colors.red),
//               const SizedBox(width: 15),
//               _buildStatItem("Min", "${minTemp.toStringAsFixed(1)}°C", Icons.arrow_downward, Colors.blue),
//               const SizedBox(width: 15),
//               _buildStatItem("Avg", "${avgTemp.toStringAsFixed(1)}°C", Icons.shutter_speed, Colors.green),
//             ],
//           ).animate().fadeIn(delay: 400.ms),
//         ],
//       ),
//     );
//   }

//   LineChartData mainData() {
//     return LineChartData(
//       gridData: FlGridData(
//         show: true, 
//         drawVerticalLine: false, 
//         getDrawingHorizontalLine: (value) => FlLine(color: Colors.white10, strokeWidth: 1)
//       ),
//       titlesData: FlTitlesData(
//         show: true,
//         rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
//         topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
//         bottomTitles: AxisTitles(
//           sideTitles: SideTitles(
//             showTitles: true,
//             getTitlesWidget: (value, meta) {
//               const style = TextStyle(color: Colors.grey, fontSize: 10);
//               // نعرض أرقام تدل على ترتيب النقاط
//               return Text('P${value.toInt() + 1}', style: style);
//             },
//           ),
//         ),
//       ),
//       borderData: FlBorderData(show: false),
//       minX: 0, 
//       maxX: 9, 
//       minY: 0, 
//       maxY: 50, // نثبت الحد الأقصى لدرجة الحرارة لسهولة الملاحظة
//       lineBarsData: [
//         LineChartBarData(
//           // تحويل قائمة tempHistory إلى نقاط FlSpot
//           spots: tempHistory.asMap().entries.map((e) {
//             return FlSpot(e.key.toDouble(), e.value);
//           }).toList(),
//           isCurved: true,
//           gradient: const LinearGradient(colors: [Colors.orange, Colors.redAccent]),
//           barWidth: 4,
//           isStrokeCapRound: true,
//           dotData: const FlDotData(show: true), // إظهار النقاط لمتابعة التغيير
//           belowBarData: BarAreaData(
//             show: true,
//             gradient: LinearGradient(
//               colors: [Colors.orange.withOpacity(0.3), Colors.orange.withOpacity(0)]
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildStatItem(String label, String value, IconData icon, Color color) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 15),
//         decoration: BoxDecoration(
//           color: AppColor.containerColor,
//           borderRadius: BorderRadius.circular(20),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, color: color, size: 20),
//             const SizedBox(height: 5),
//             Text(value, style: const TextStyle(color: AppColor.headerTextColor, fontWeight: FontWeight.bold, fontSize: 16)),
//             Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iot/utils/app_color.dart';

class AnalyticsView extends StatelessWidget {
const AnalyticsView({super.key});

@override
Widget build(BuildContext context) {
return SingleChildScrollView(
padding: const EdgeInsets.all(20),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text(
"Data Analytics",
style: TextStyle(
color: AppColor.headerTextColor,
fontSize: 24,
fontWeight: FontWeight.bold),
).animate().fadeIn().slideX(),

const SizedBox(height: 5),

Text(
"Temperature variations over the last 24h",
style: TextStyle(
color: AppColor.textColor.withOpacity(0.7)),
),

const SizedBox(height: 30),

// كارد الجراف
Container(
height: 300,
width: double.infinity,
padding: const EdgeInsets.only(
right: 20,
top: 20,
bottom: 10),
decoration: BoxDecoration(
color: AppColor.containerColor,
borderRadius: BorderRadius.circular(25),
border: Border.all(
color: Colors.orange.withOpacity(0.2)),
),
child: LineChart(
mainData(),
),
).animate().scale(
delay: 200.ms,
duration: 500.ms,
curve: Curves.easeOutBack),

const SizedBox(height: 30),

// قسم الإحصائيات السريعة
const Text(
"Daily Highlights",
style: TextStyle(
color: AppColor.headerTextColor,
fontSize: 20,
fontWeight: FontWeight.bold),
),

const SizedBox(height: 15),

Row(
children: [
_buildStatItem(
"Max",
"31°C",
Icons.arrow_upward,
Colors.red),

const SizedBox(width: 15),

_buildStatItem(
"Min",
"19°C",
Icons.arrow_downward,
Colors.blue),

const SizedBox(width: 15),

_buildStatItem(
"Avg",
"24°C",
Icons.shutter_speed,
Colors.green),
],
).animate().fadeIn(delay: 400.ms),
],
),
);
}

// إعدادات وبيانات الجراف
LineChartData mainData() {
return LineChartData(
gridData: FlGridData(
show: true,
drawVerticalLine: false,
getDrawingHorizontalLine: (value) => FlLine(
color: Colors.white10,
strokeWidth: 1)),

titlesData: FlTitlesData(
show: true,
rightTitles: const AxisTitles(
sideTitles: SideTitles(showTitles: false)),

topTitles: const AxisTitles(
sideTitles: SideTitles(showTitles: false)),

bottomTitles: AxisTitles(
sideTitles: SideTitles(
showTitles: true,
getTitlesWidget: (value, meta) {
const style = TextStyle(
color: Colors.grey,
fontSize: 10);

switch (value.toInt()) {
case 2:
return const Text('10AM', style: style);

case 5:
return const Text('2PM', style: style);

case 8:
return const Text('6PM', style: style);

case 11:
return const Text('10PM', style: style);
}

return const Text('');
},
),
),
),

borderData: FlBorderData(show: false),

minX: 0,
maxX: 11,
minY: 0,
maxY: 6,

lineBarsData: [
LineChartBarData(
spots: const [
FlSpot(0, 3),
FlSpot(2.6, 2),
FlSpot(4.9, 5),
FlSpot(6.8, 3.1),
FlSpot(8, 4),
FlSpot(9.5, 3),
FlSpot(11, 4),
],

isCurved: true,

gradient: const LinearGradient(
colors: [
Colors.orange,
Colors.redAccent]),

barWidth: 4,
isStrokeCapRound: true,

dotData: const FlDotData(show: false),

belowBarData: BarAreaData(
show: true,
gradient: LinearGradient(
colors: [
Colors.orange.withOpacity(0.3),
Colors.orange.withOpacity(0)
])),
),
],
);
}

Widget _buildStatItem(
String label,
String value,
IconData icon,
Color color) {

return Expanded(
child: Container(
padding: const EdgeInsets.symmetric(vertical: 15),

decoration: BoxDecoration(
color: AppColor.containerColor,
borderRadius: BorderRadius.circular(20),
),

child: Column(
children: [
Icon(icon, color: color, size: 20),

const SizedBox(height: 5),

Text(
value,
style: const TextStyle(
color: AppColor.headerTextColor,
fontWeight: FontWeight.bold,
fontSize: 18)),

Text(
label,
style: const TextStyle(
color: Colors.grey,
fontSize: 15)),
],
),
),
);
}
}