import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_application_1/all_booking_Screen.dart';
import 'package:flutter_application_1/garage_selection.dart';
import 'package:flutter_application_1/track_booking.dart';
import 'package:flutter_application_1/user_profile_screen.dart';

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  State<BottomNavigationWidget> createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  int currentSelectedIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const BookingsScreen(),
    const TrackBookingScreen(),
    const UserProfileScreen(),
    // MechanicProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Match home screen gradient background
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A1A1A), Color(0xFF2C1B1B)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: _pages[currentSelectedIndex],
      ),

      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2C1B1B), Color(0xFF1A1A1A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: CurvedNavigationBar(
          index: currentSelectedIndex,
          backgroundColor: Colors.white, // blend with gradient
          color: Colors.black.withOpacity(
            0.85,
          ), // semi-transparent elegant look
          buttonBackgroundColor: const Color.fromARGB(
            255,
            246,
            63,
            124,
          ), // pink accent circle
          height: 60,
          animationDuration: const Duration(milliseconds: 300),
          items: const [
            Icon(Icons.home, size: 28, color: Colors.white),
            Icon(Icons.calendar_today, size: 28, color: Colors.white),
            Icon(Icons.location_on, size: 28, color: Colors.white),
            Icon(Icons.person, size: 28, color: Colors.white),
          ],
          onTap: (index) {
            log("Index : $index");
            setState(() {
              currentSelectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
