import 'package:flutter/material.dart';
import 'package:flutter_application_1/loginscreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'bottom_navigation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _bikePosition = -400; // Start position (off the left side)

  @override
  void initState() {
    super.initState();
    _startAnimation();
    _checkLoginStatus();
  }

  void _startAnimation() {
    Future.delayed(const Duration(milliseconds: 500), () {
      setState(() {
        _bikePosition = 400; // Move across the screen to right
      });
    });
  }

  // ✅ Check if user already logged in
  Future<void> _checkLoginStatus() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    await Future.delayed(const Duration(seconds: 5)); // Wait for splash time

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const BottomNavigationWidget()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // 🌆 Background Image
          CachedNetworkImage(
            imageUrl:
                "https://e1.pxfuel.com/desktop-wallpaper/366/15/desktop-wallpaper-super-amoled-for-android-super-bike-yamaha-amoled-thumbnail.jpg",
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.4),
            colorBlendMode: BlendMode.darken,
            placeholder: (context, url) =>
                const Center(child: CircularProgressIndicator(color: Colors.white)),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          ),

          // 🏍️ App Title and Slogan
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "AutoCare",
                  style: GoogleFonts.orbitron(
                    color: Colors.white,
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 10),
                AnimatedTextKit(
                  animatedTexts: [
                    FadeAnimatedText(
                      'Your Ride, Our Pride',
                      textStyle: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 18,
                      ),
                    ),
                    FadeAnimatedText(
                      'Fast • Reliable • Trusted',
                      textStyle: GoogleFonts.poppins(
                        color: Colors.white70,
                        fontSize: 18,
                      ),
                    ),
                  ],
                  repeatForever: true,
                ),
              ],
            ),
          ),

          // 🏍️ Moving Bike Animation
          AnimatedPositioned(
            duration: const Duration(seconds: 5),
            curve: Curves.easeInOut,
            bottom: 50,
            left: _bikePosition,
            child: Image.network(
              'https://media.triumphmotorcycles.co.uk/image/upload/f_auto,fl_lossy/q_auto:eco/sitecoremedialibrary/media-library/images/motorcycles/speed%20twin%201200_rs%202025/family%20and%20variant%20page%20images/speed-twin-1200-rs-my25-accessories-gif-1410x793.gif',
              width: 500,
              height: 500,
            ),
          ),
        ],
      ),
    );
  }
}
