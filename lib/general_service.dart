import 'package:flutter/material.dart';
import 'package:flutter_application_1/bookingdetails.dart';
import 'package:google_fonts/google_fonts.dart';

class GeneralServicePage extends StatefulWidget {
  const GeneralServicePage({super.key});

  @override
  State<GeneralServicePage> createState() => _GeneralServicePageState();
}

class _GeneralServicePageState extends State<GeneralServicePage> {
  final List<String> services = [
    "Engine oil check and replacement",
    "Air & oil filter cleaning",
    "Brake adjustment",
    "Chain lubrication",
    "Battery check",
    "Tyre pressure inspection",
    "Bike wash and polish",
  ];

  final Set<int> selectedServices = {};

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.orangeAccent),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          "General Service",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.orangeAccent,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Included Services",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: services.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.grey[900],
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: CheckboxListTile(
                      value: selectedServices.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedServices.add(index);
                          } else {
                            selectedServices.remove(index);
                          }
                        });
                      },
                      title: Text(
                        services[index],
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      activeColor: Colors.orangeAccent,
                      secondary: const Icon(
                        Icons.check_circle_outline,
                        color: Colors.green,
                      ),
                      checkColor: Colors.white,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Booking ${selectedServices.length} selected services",
                      ),
                    ),
                  );
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => BookingDetailsScreen(),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.pinkAccent, Colors.orangeAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.book_online, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        "Book Service",
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
