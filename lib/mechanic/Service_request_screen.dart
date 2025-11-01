import 'package:flutter/material.dart';

class ServiceRequestsScreen extends StatefulWidget {
  const ServiceRequestsScreen({Key? key}) : super(key: key);

  @override
  State<ServiceRequestsScreen> createState() => _ServiceRequestsScreenState();
}

class _ServiceRequestsScreenState extends State<ServiceRequestsScreen> {
  // Dummy data for requests
  final List<Map<String, String>> serviceRequests = [
    {
      'customer': 'Rohan Patil',
      'contact': '+91 9876543210',
      'bike': 'Hero Splendor | MH12 AB 4567',
      'service': 'General Service',
      'distance': '2.3 km away',
    },
    {
      'customer': 'Amit Deshmukh',
      'contact': '+91 9865432109',
      'bike': 'Honda Activa | MH14 XY 1234',
      'service': 'Engine Repair',
      'distance': '4.5 km away',
    },
    {
      'customer': 'Sneha Kulkarni',
      'contact': '+91 9845123789',
      'bike': 'Bajaj Pulsar | MH13 AZ 4321',
      'service': 'Brake Check',
      'distance': '1.2 km away',
    },
  ];

  @override
  Widget build(BuildContext context) {
    double screenW = MediaQuery.of(context).size.width;
    double screenH = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 2,
        title: const Text(
          'Service Requests',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        actions: const [
          Icon(Icons.refresh, color: Colors.white),
          SizedBox(width: 10),
          Icon(Icons.notifications_none, color: Colors.white),
          SizedBox(width: 10),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(screenW * 0.04),
        child: Column(
          children: [
            // 🔍 Search and Filter
            Container(
              padding: EdgeInsets.symmetric(horizontal: screenW * 0.04),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.black54),
                  SizedBox(width: screenW * 0.02),
                  const Expanded(
                    child: TextField(
                      style: TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        hintText: 'Search requests...',
                        hintStyle: TextStyle(color: Colors.black54),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const Icon(Icons.settings, color: Colors.black54),
                ],
              ),
            ),

            SizedBox(height: screenH * 0.02),

            // 📋 List of Requests
            Expanded(
              child: ListView.builder(
                itemCount: serviceRequests.length,
                itemBuilder: (context, index) {
                  final req = serviceRequests[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: screenH * 0.02),
                    padding: EdgeInsets.all(screenW * 0.04),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111111),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white24, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildTextRow('👤 Customer:', req['customer']!),
                        _buildTextRow('📞 Contact:', req['contact']!),
                        _buildTextRow('🏍️ Bike:', req['bike']!),
                        _buildTextRow('🧰 Service:', req['service']!),
                        _buildTextRow('📍 Distance:', req['distance']!),

                        SizedBox(height: screenH * 0.015),

                        // ✅ Action Buttons
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                onPressed: () {
                                 // Navigator.of(context).push(MaterialPageRoute(builder: (context)=>AutoCareMechanicApp()));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Request Accepted'),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                },
                                child: const Text('ACCEPT'),
                              ),
                            ),
                            SizedBox(width: screenW * 0.04),
                            Expanded(
                              child: OutlinedButton(
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Colors.white),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                onPressed: () {
                                  setState(() {
                                    serviceRequests.removeAt(index);
                                  });
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Request Rejected'),
                                      backgroundColor: Colors.redAccent,
                                    ),
                                  );
                                },
                                child: const Text('REJECT'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🧩 Helper widget for rows
  Widget _buildTextRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label ',
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
