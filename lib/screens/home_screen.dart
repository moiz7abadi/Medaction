import 'package:flutter/material.dart';
import 'package:project/screens/check_screen.dart';
import 'package:project/screens/med_screen.dart';
import 'package:project/screens/setting_screen.dart';
import 'package:project/screens/medical_record_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key, key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Widget> _screens = [
    const CheckScreen(),
    MedScreen(),
    const MedicalRecordScreen(),
    const SettingScreen(),
  ];
  void _selectscreen(int index) {
    setState(() {
      selectedscreenindex = index;
    });
  }

  int selectedscreenindex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[selectedscreenindex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedscreenindex,
        onTap: _selectscreen,
        selectedFontSize: 20,
        unselectedFontSize: 15,
        selectedLabelStyle: const TextStyle(fontFamily: 'PoetsenOne'),
        unselectedLabelStyle: const TextStyle(fontFamily: 'PoetsenOne'),
        selectedItemColor: const Color.fromARGB(255, 255, 2, 120),
        unselectedItemColor: const Color.fromARGB(255, 0, 0, 0),
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.check), label: 'Check'),
          BottomNavigationBarItem(icon: Icon(Icons.alarm_add), label: 'Add'),
          BottomNavigationBarItem(
              icon: Icon(Icons.medical_services), label: 'Support'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Setting'),
        ],
      ),
    );
  }
}
