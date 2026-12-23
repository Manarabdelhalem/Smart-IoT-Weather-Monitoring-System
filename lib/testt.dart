import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';

class Testt extends StatelessWidget {
   Testt({super.key});

 // تعريف الـ Reference
final _tempRef = FirebaseDatabase.instance.ref('temperature');

@override
Widget build(BuildContext context) {
  return StreamBuilder(
    stream: _tempRef.onValue, // هنا بنراقب القيمة
    builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
      if (snapshot.hasData && snapshot.data!.snapshot.value != null) {
        // سحب القيمة من الـ snapshot
        var tempValue = snapshot.data!.snapshot.value.toString();
        
        return Text(
          "الحرارة الآن: $tempValue °C",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        );
      } else if (snapshot.hasError) {
        return Text("حدث خطأ في جلب البيانات");
      } else {
        return CircularProgressIndicator(); // بيظهر لحد ما الداتا توصل
      }
    },
  );
}
}


              // const SizedBox(height: 30),
              // const Text(
              //   "Quick Actions",
              //   style: TextStyle(
              //     color: AppColor.headerTextColor,
              //     fontSize: 20,
              //     fontWeight: FontWeight.bold,
              //   ),
              // ),
              // const SizedBox(height: 15),

              // // Horizontal Actions
              // Row(
              //   children: [
              //     Expanded(
              //       child: _buildActionButton("Update Data", Icons.refresh),
              //     ),
              //     const SizedBox(width: 10),
              //     Expanded(
              //       child: _buildActionButton("History", Icons.history),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 20),