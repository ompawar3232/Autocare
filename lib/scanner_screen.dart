import 'package:flutter/material.dart';
import 'package:flutter_application_1/invoice_screen.dart';
import 'package:lottie/lottie.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  void scanner(BuildContext context) {
    Future.delayed(const Duration(seconds: 3), () async {
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const InvoiceScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    scanner(context);

    const pinkAccent = Color(0xFFFF6B81);
    const orangeAccent = Color(0xFFFFA726);

    return Scaffold(
      extendBodyBehindAppBar: true,
      body: SizedBox.expand(
        // makes background fill full screen
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF1A1A1A), // top deep dark tone
                Color(0xFF2C1B1B), // bottom soft red-brown tone
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Lottie animation centered
              Lottie.asset("assets/animations/scanning.json", height: 250),

              const SizedBox(height: 25),

              const Text(
                "Scanning your invoice...",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 40),

              // Gradient progress bar
              Container(
                width: 200,
                height: 6,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    colors: [pinkAccent, orangeAccent],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
              ),

              const SizedBox(height: 60),

              // Gradient "Please Wait"
              ShaderMask(
                shaderCallback:
                    (bounds) => const LinearGradient(
                      colors: [pinkAccent, orangeAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ).createShader(bounds),
                child: const Text(
                  "Please wait...",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
