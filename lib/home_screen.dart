// import 'package:flutter/material.dart';
// import 'package:iot/app_color.dart';
// import 'package:iot/container_widget.dart';

// class HomeScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColor.backgroundColor,
//       appBar: AppBar(
//         backgroundColor: AppColor.containerColor,
//         title: Text('Smart Weather Station,',
//         style: TextStyle(
//           color: AppColor.buttonColor,
//           fontSize: 24,
//         ),),
//       ),
//       // body: Center(
//       //   child: SingleChildScrollView(
//       //     child: Column(
//       //       crossAxisAlignment: CrossAxisAlignment.center,
//       //       mainAxisAlignment: MainAxisAlignment.center,
//       //       children: [
//       //         ContainerWidget(
//       //           title: 'Temperature',
//       //           value: '25°C',
//       //           state: 'Normal',
//       //           iconData: Icons.thermostat_outlined,
//       //         ),
//       //         ContainerWidget(
//       //           title: 'Humidity',
//       //           value: '60%',
//       //           state: 'Normal',
//       //           iconData: Icons.water_drop_outlined,
//       //         ),
//       //          ContainerWidget(
//       //           title: 'Sunlight',
//       //           value: 'Good',
//       //           state: 'Normal',
//       //           iconData: Icons.wb_sunny_outlined,
//       //         ),
//       //       ],
//       //     ),
//       //   ),
//       // ), 
//       //
//       body: Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         children: [
//           Icon(Icons.wb_cloudy_outlined,
//           size: 100,color: AppColor.textColor,),
//             SizedBox(height: 10,),
//             Text("Welcome to your Smart Weather Station",
//             style: TextStyle(
//               color: AppColor.textColor,
//               fontSize: 22,
//             ),),
//           Text("Quick Actions",
//           style: TextStyle(
//             color: AppColor.textColor,
//             fontSize: 24,
//           ),),
//           SizedBox(height: 20,),
//           ElevatedButton(onPressed: (){}, child: Text("🌡️Check Temperature"),
//           style: ElevatedButton.styleFrom(
//             elevation: 5,
//             minimumSize: Size(230, 60),
//             backgroundColor: AppColor.buttonColor,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//           ),),
//           SizedBox(height: 20,),
//           ElevatedButton(onPressed: (){},
//            child: Text("💧Check Humidity",
//            style: TextStyle(
//             color: AppColor.headerTextColor,
//             fontSize: 22,
//            ),),
//           style: ElevatedButton.styleFrom(
//             elevation: 5,
//             minimumSize: Size(230, 60),
//             shadowColor: Color(Colors.grey.withOpacity(0.5).value),
//             backgroundColor: AppColor.containerColor,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//           ),),
//           SizedBox(height: 20,),
//           ElevatedButton(onPressed: (){}, child: Text("☀️Check Sunlight"),
//           style: ElevatedButton.styleFrom(
//             elevation: 5,
//             minimumSize: Size(230, 60),
//             backgroundColor: AppColor.buttonColor,
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(20),
//             ),
//           ),),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:iot/app_color.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Weather Station',
          style: TextStyle(
            color: AppColor.headerTextColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: AppColor.buttonColor),
            onPressed: () {},
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              const SizedBox(height: 10),
              Center(
                child: Column(
                  children: [
                    const Icon(Icons.wb_cloudy_outlined,
                        size: 80, color: AppColor.buttonColor),
                    const SizedBox(height: 15),
                    Text(
                      "25°C", // قراءة أساسية كبيرة
                      style: TextStyle(
                        color: AppColor.headerTextColor,
                        fontSize: 48,
                        fontWeight: FontWeight.w200,
                      ),
                    ),
                    const Text(
                      "Cairo, Egypt",
                      style: TextStyle(color: AppColor.textColor, fontSize: 16),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              const Text(
                "Sensor Data",
                style: TextStyle(
                  color: AppColor.headerTextColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              // Grid of Sensor Cards
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.1,
                children: [
                  _buildSensorCard("Temperature", "25°C", Icons.thermostat, AppColor.buttonColor),
                  _buildSensorCard("Humidity", "60%", Icons.water_drop, AppColor.accentColor),
                  _buildSensorCard("Sunlight", "Good", Icons.wb_sunny, Colors.orange),
                  _buildSensorCard("Air Quality", "Clean", Icons.air, Colors.greenAccent),
                ],
              ),

              const SizedBox(height: 30),
              const Text(
                "Quick Actions",
                style: TextStyle(
                  color: AppColor.headerTextColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),

              // Horizontal Actions
              Row(
                children: [
                  Expanded(
                    child: _buildActionButton("Update Data", Icons.refresh),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildActionButton("History", Icons.history),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget مساعد لبناء كروت المستشعرات
  Widget _buildSensorCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColor.containerColor,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppColor.textColor.withOpacity(0.05)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 30),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value,
                  style: const TextStyle(
                      color: AppColor.headerTextColor,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              Text(title,
                  style: const TextStyle(color: AppColor.textColor, fontSize: 14)),
            ],
          ),
        ],
      ),
    );
  }

  // Widget مساعد لبناء أزرار المهام
  Widget _buildActionButton(String label, IconData icon) {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: Icon(icon, size: 18, color: AppColor.backgroundColor),
      label: Text(label, style: const TextStyle(color: AppColor.backgroundColor, fontWeight: FontWeight.bold)),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.buttonColor,
        padding: const EdgeInsets.symmetric(vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
    );
  }
}