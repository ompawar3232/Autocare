import 'package:flutter/material.dart';
import 'package:flutter_application_1/bookingdetails.dart';
import 'package:google_fonts/google_fonts.dart';

class SpareChangePage extends StatefulWidget {
  const SpareChangePage({super.key});

  @override
  State<SpareChangePage> createState() => _SpareChangePageState();
}

class _SpareChangePageState extends State<SpareChangePage> {
  final List<String> spares = [
    "Tyre & tube replacement",
    "Battery replacement",
    "Brake pad change",
    "Spark plug change",
    "Chain & sprocket set",
    "Headlight & taillight change",
    "Seat cover replacement",
    "Air/oil filter replacement",
    "Genuine parts installation",
  ];

  final Set<int> selectedSpares = {};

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
          "Spare Change",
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
              "Available Spare Services",
              style: GoogleFonts.poppins(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: spares.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.grey[900],
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: CheckboxListTile(
                      value: selectedSpares.contains(index),
                      onChanged: (value) {
                        setState(() {
                          if (value == true) {
                            selectedSpares.add(index);
                          } else {
                            selectedSpares.remove(index);
                          }
                        });
                      },
                      title: Text(
                        spares[index],
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      activeColor: Colors.orangeAccent,
                      secondary: const Icon(
                        Icons.handyman_outlined,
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
                        "Booking ${selectedSpares.length} spare change services",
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
