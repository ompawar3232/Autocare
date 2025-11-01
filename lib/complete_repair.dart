import 'package:flutter/material.dart';
import 'package:flutter_application_1/bookingdetails.dart';
import 'package:google_fonts/google_fonts.dart';

class CompleteRepairPage extends StatefulWidget {
  const CompleteRepairPage({super.key});

  @override
  State<CompleteRepairPage> createState() => _CompleteRepairPageState();
}

class _CompleteRepairPageState extends State<CompleteRepairPage> {
  final List<String> repairs = [
    "Engine diagnosis and repair",
    "Clutch and gear fix",
    "Suspension service",
    "Electrical wiring repair",
    "Brake pad/ Disc Pad replacement",
    "Body dent removal",
  ];

  final Set<int> selectedRepairs = {};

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
          "Complete Repair",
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
              "Included Repairs",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: repairs.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.grey[900],
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: CheckboxListTile(
                      value: selectedRepairs.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedRepairs.add(index);
                          } else {
                            selectedRepairs.remove(index);
                          }
                        });
                      },
                      title: Text(
                        repairs[index],
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      activeColor: Colors.orangeAccent,
                      secondary: const Icon(
                        Icons.build_circle_outlined,
                        color: Colors.green,
                      ),
                      checkColor: Colors.white,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Booking ${selectedRepairs.length} selected repair services",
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
