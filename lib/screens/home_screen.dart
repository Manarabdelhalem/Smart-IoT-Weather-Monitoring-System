
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iot/analytic_view.dart';
import 'package:iot/screens/control_screen.dart';
import 'package:iot/screens/dash_board.dart';
import 'package:iot/utils/app_color.dart'; 

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}


class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final DatabaseReference _dbRef = FirebaseDatabase.instance.ref();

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
            color: AppColor.buttonColor,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      
      // استخدام StreamBuilder واحد يراقب كل التغييرات
      body: StreamBuilder(
        stream: _dbRef.onValue,
        builder: (context, AsyncSnapshot<DatabaseEvent> snapshot) {
          if (snapshot.hasError) return Center(child: Text("Error: ${snapshot.error}"));
          if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
            return const Center(child: CircularProgressIndicator());
          }

          // تحويل البيانات لـ Map للوصول للقيم بسهولة
          Map<dynamic, dynamic> data = snapshot.data!.snapshot.value as Map<dynamic, dynamic>;

          // هنا نحدد أي صفحة ستظهر بناءً على الـ Index مع تمرير البيانات لها
          final List<Widget> _pages = [
            DashboardView(data: data),   // نمرر الـ data للـ Dashboard
            AnalyticsView(),
            ControlView(data: data),      // نمرر الـ data للـ Control لو محتاجها
          ];

          // IndexedStack يحافظ على حالة الصفحات عند التنقل
          return IndexedStack(
            index: _currentIndex,
            children: _pages,
          );
        },
      ),
      
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  // ميثود منفصلة لتنظيم كود الـ Nav Bar
  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColor.containerColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: Colors.transparent,
        elevation: 0,
        selectedItemColor: AppColor.buttonColor,
        unselectedItemColor: Colors.grey.withOpacity(0.5),
        showSelectedLabels: true,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: "Analytics"),
          BottomNavigationBarItem(icon: Icon(Icons.tune), label: "Control"),
        ],
      ),
    );
  }
}