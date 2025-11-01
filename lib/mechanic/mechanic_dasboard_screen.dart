import 'package:flutter/material.dart';

class AutoCareMechanicApp extends StatelessWidget {
  const AutoCareMechanicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AutoCare – Mechanic Panel',
      theme: ThemeData(
        brightness: Brightness.dark, // Dark mode
        scaffoldBackgroundColor: const Color(0xFF121212), // Dark background
        fontFamily: 'Poppins',
        colorScheme: const ColorScheme.dark(
          primary: Color.fromARGB(255, 90, 90, 90),
          secondary: Colors.grey,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 0,
          ),
        ),
      ),
      home: const MechanicDashboard(),
    );
  }
}

class MechanicDashboard extends StatelessWidget {
  const MechanicDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // Responsive dimensions

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black87,
        elevation: 1,
        title: const Text(
          "AutoCare – Mechanic Panel",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        actions: [
          Center(
            child: Text(
              "13 Oct 2025, Monday",
              style: TextStyle(fontSize: 14, color: Colors.white70),
            ),
          ),
          const SizedBox(width: 20),
          // const CircleAvatar(
          //   backgroundColor: Colors.white24,
          //   child: Icon(Icons.person, color: Colors.white),
          // ),
          const SizedBox(width: 15),
        ],
      ),

      // Main Dashboard Body
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Section Title
            const Text(
              "Today's Summary",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 0, 0),
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 16),

            // Responsive card layout using Wrap
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                summaryCard("Pending Requests", "4 Requests", Icons.notifications,
                    const Color.fromARGB(255, 0, 0, 0)),
                summaryCard("Ongoing Jobs", "2 Active", Icons.build, Colors.orangeAccent),
                summaryCard("Completed Today", "5 Jobs", Icons.check_circle,
                    Colors.greenAccent),
                summaryCard("Earnings Today", "₹1,250", Icons.attach_money,
                    Colors.amberAccent),
              ],
            ),

            const SizedBox(height: 30),

            // Quick Action Buttons with better spacing and style
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  actionButton("Accept New Request", Colors.blueGrey, Colors.white),
                  const SizedBox(width: 16),
                  actionButton("View Service History", const Color.fromARGB(255, 145, 183, 202), Colors.black87),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // Ongoing Jobs Section Title
            const Text(
              "Ongoing Jobs",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 0, 0),
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 16),

            Column(
              children: [
                jobCard("Rahul Sharma", "Hinjewadi Phase 2", "Engine Oil Change",
                    "In Progress (60%)", "10:30 AM"),
                jobCard("Amit Patil", "Wakad", "Chain Adjustment", "In Progress (30%)",
                    "11:15 AM"),
              ],
            ),

            const SizedBox(height: 35),

            // Earnings Overview Section
            earningsOverviewCard(),
          ],
        ),
      ),

      // Floating Action Button for notifications with subtle shadow
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Colors.blueAccent,
      //   onPressed: () {},
      //   elevation: 6,
      //   child: const Icon(Icons.notifications, color: Colors.white),
      // ),
    );
  }

  // Summary Card with accent color and subtle shadow
  Widget summaryCard(String title, String data, IconData icon, Color accentColor) {
    return Container(
      width: 180,
      //height: 110,
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.3),
            //blurRadius: 4,
          //  spreadRadius: 3,
           // offset: const Offset(2, 0),
          )
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: accentColor, size: 32),
          const SizedBox(height: 10),
          Text(title,
              style: const TextStyle(
                fontSize: 14,
                color: Color.fromARGB(179, 0, 0, 0),
                fontWeight: FontWeight.w600,
              )),
          Text(data,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: accentColor,
              )),
        ],
      ),
    );
  }

  // Action Button with smooth shadow and rounded corners
  Widget actionButton(String text, Color bgColor, Color textColor) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: textColor,
        elevation: 4,
        shadowColor: bgColor.withOpacity(0.6),
        side: BorderSide(color: Colors.white24, width: 1),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: () {},
      child: Text(text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 16,
            letterSpacing: 0.3,
          )),
    );
  }

  // Job Card with gradient background and neat layout
  Widget jobCard(
      String name, String location, String service, String status, String time) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueGrey.shade900, Colors.blueGrey.shade800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 6,
            offset: Offset(0, 4),
          )
        ],
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _jobInfoRow("🏍️ Customer:", name),
          const SizedBox(height: 6),
          _jobInfoRow("📍 Location:", location),
          const SizedBox(height: 6),
          _jobInfoRow("🔧 Service Type:", service),
          const SizedBox(height: 6),
          _jobInfoRow("⏱ Status:", status),
          const SizedBox(height: 6),
          _jobInfoRow("🕒 Started:", time),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  foregroundColor: Colors.blueAccent.shade200,
                ),
                child: const Text("Update Status"),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  elevation: 4,
                  shadowColor: Colors.blueAccent.withOpacity(0.5),
                ),
                child: const Text("Complete"),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _jobInfoRow(String label, String value) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
              text: "$label ",
              style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontSize: 15)),
          TextSpan(
              text: value,
              style: const TextStyle(color: Colors.white70, fontSize: 15)),
        ],
      ),
    );
  }

  // Earnings Overview Card with subtle gradient and neat typography
  Widget earningsOverviewCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blueGrey.shade900, Colors.blueGrey.shade800],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black38,
            blurRadius: 6,
            offset: Offset(0, 4),
          )
        ],
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text("Earnings Overview",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.4)),
          SizedBox(height: 12),
          Text("📊 Earnings chart will be displayed here (Weekly/Monthly view)",
              style: TextStyle(color: Colors.white70, fontSize: 16)),
        ],
      ),
    );
  }
}