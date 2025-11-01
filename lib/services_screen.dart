import 'package:flutter/material.dart';
import 'package:flutter_application_1/complete_repair.dart';
import 'package:flutter_application_1/emergency_help.dart';
import 'package:flutter_application_1/general_service.dart';
import 'package:flutter_application_1/spare_change.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:developer';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter_application_1/all_booking_Screen.dart';
import 'package:flutter_application_1/garage_selection.dart';
import 'package:flutter_application_1/track_booking.dart';
import 'package:flutter_application_1/user_profile_screen.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({super.key});

  @override
  State<ServicesScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<ServicesScreen> {
  int _currentSlide = 0;
  int _currentSelectedIndex = 0;

  final List<String> carouselTexts = [
    "Get 20% off on General Service!",
    "Complete Repair starting from 999 INR!",
    "Spare Parts Replacement at Best Price!",
  ];

  final List<Widget> _pages = [
    const HomePage(),
    const BookingsScreen(),
    const TrackBookingScreen(),
    const UserProfileScreen(),
  ];

  void _onNavBarTap(int index) {
    log("Index : $index");
    setState(() {
      _currentSelectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.orangeAccent),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        title: const Text(
          "Services",
          style: TextStyle(
            color: Colors.orangeAccent,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),
      body:
          _currentSelectedIndex == 0
              ? SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(width * 0.04),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Carousel Slider
                      SizedBox(
                        height: height * 0.12,
                        child: PageView.builder(
                          itemCount: carouselTexts.length,
                          onPageChanged: (index) {
                            setState(() {
                              _currentSlide = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.symmetric(
                                horizontal: width * 0.02,
                              ),
                              padding: EdgeInsets.all(width * 0.04),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [
                                    Color.fromARGB(255, 205, 60, 120),
                                    Color(0xFF2575FC),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.3),
                                    blurRadius: 6,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  carouselTexts[index],
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: width * 0.04,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Carousel indicator
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          carouselTexts.length,
                          (index) => Container(
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: _currentSlide == index ? 12 : 8,
                            height: _currentSlide == index ? 12 : 8,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color:
                                  _currentSlide == index
                                      ? Colors.blueAccent
                                      : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.03),

                      // Optional Text Banner
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(width * 0.04),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.white10, Colors.white12],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          "Choose your service and book instantly!",
                          textAlign: TextAlign.center,
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                            fontSize: width * 0.04,
                          ),
                        ),
                      ),
                      SizedBox(height: height * 0.03),

                      // GridView for services
                      Expanded(
                        child: GridView.count(
                          crossAxisCount: width < 600 ? 2 : 4,
                          crossAxisSpacing: width * 0.04,
                          mainAxisSpacing: width * 0.04,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => GeneralServicePage(),
                                  ),
                                );
                              },
                              child: gradientServiceCard(
                                "assets/generalservice.jpeg",
                                "General Service",
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => CompleteRepairPage(),
                                  ),
                                );
                              },
                              child: gradientServiceCard(
                                "assets/completerepair.jpeg",
                                "Complete Repair",
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => SpareChangePage(),
                                  ),
                                );
                              },
                              child: gradientServiceCard(
                                "assets/sparechange.jpeg",
                                "Spare Change",
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => EmergencyHelpPage(),
                                  ),
                                );
                              },
                              child: gradientServiceCard(
                                "assets/Punctureassits.jpeg",
                                "Emergency Assist",
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )
              : _pages[_currentSelectedIndex],
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2C1B1B), Color(0xFF1A1A1A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: CurvedNavigationBar(
          index: _currentSelectedIndex,
          backgroundColor: Colors.transparent,
          color: Colors.black.withOpacity(0.85),
          buttonBackgroundColor: const Color.fromARGB(255, 246, 63, 124),
          height: 60,
          animationDuration: const Duration(milliseconds: 300),
          items: const [
            Icon(Icons.home, size: 28, color: Colors.white),
            Icon(Icons.calendar_today, size: 28, color: Colors.white),
            Icon(Icons.location_on, size: 28, color: Colors.white),
            Icon(Icons.person, size: 28, color: Colors.white),
          ],
          onTap: _onNavBarTap,
        ),
      ),
    );
  }

  Widget gradientServiceCard(String imgPath, String title) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 206, 75, 147),
            Color.fromARGB(255, 218, 203, 77),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(imgPath, height: 60),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
