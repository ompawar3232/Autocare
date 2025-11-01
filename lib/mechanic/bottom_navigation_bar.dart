import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_application_1/mechanic/Service_request_screen.dart';
import 'package:flutter_application_1/mechanic/mechanic_dasboard_screen.dart';
import 'package:flutter_application_1/mechanic/profile_screen.dart';

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  State<BottomNavigationWidget> createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  int currentSelectedIndex = 0;

  final List<Widget> _pages = [
    const MechanicDashboard(),
    const ServiceRequestsScreen(),
    // const GameScreen(),
    MechanicProfileScreen(),
    // const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[currentSelectedIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: currentSelectedIndex,
        backgroundColor: Colors.black, // body background shows here
        color: Colors.white, // bar color
        buttonBackgroundColor: Colors.white, // selected button color
        height: 60,
        animationDuration: const Duration(milliseconds: 300),
        items: const [
          Icon(Icons.home, size: 30, color: Colors.black),
          Icon(Icons.list_alt, size: 30, color: Colors.black),
          //  Icon(Icons.sports_esports, size: 30, color: Colors.black),
          Icon(Icons.person, size: 30, color: Colors.black),
        ],
        onTap: (index) {
          log("Index : $index");
          setState(() {
            currentSelectedIndex = index;
          });
        },
      ),
    );
  }
}
