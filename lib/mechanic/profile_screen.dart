import 'package:flutter/material.dart';


class MechanicProfileScreen extends StatefulWidget {
  @override
  _MechanicProfileScreenState createState() => _MechanicProfileScreenState();
}

class _MechanicProfileScreenState extends State<MechanicProfileScreen> {
  bool isEditing = false; // toggle edit mode

  // Controllers to handle editable text fields
  final TextEditingController nameController =
      TextEditingController(text: "Rahul Sharma");
  final TextEditingController phoneController =
      TextEditingController(text: "+91 9876543210");
  final TextEditingController addressController =
      TextEditingController(text: "AutoCare Garage, MG Road, Hyderabad");
  final TextEditingController workingHoursController =
      TextEditingController(text: "Mon - Sat | 10:00 AM - 7:00 PM");

  List<String> skills = [
    "Engine Repair",
    "Oil Change",
    "Brake Service",
    "Electrical Work"
  ];

  final TextEditingController skillController = TextEditingController();

  void addSkill() {
    if (skillController.text.isNotEmpty) {
      setState(() {
        skills.add(skillController.text);
        skillController.clear();
      });
    }
  }

  void removeSkill(String skill) {
    setState(() {
      skills.remove(skill);
    });
  }

  void saveChanges() {
    setState(() {
      isEditing = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Profile updated successfully!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text("Profile & Settings",style: TextStyle(color: Colors.white),),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.close : Icons.edit),
            onPressed: () {
              setState(() {
                isEditing = !isEditing;
              });
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Avatar
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue.shade300,
              child: Icon(Icons.person, size: 60, color: Colors.white),
            ),
            SizedBox(height: 20),

            // Editable Fields (disabled when not editing)
            TextField(
              controller: nameController,
              enabled: isEditing,
              style: TextStyle(color: const Color.fromARGB(255, 255, 255, 255)),
              decoration: InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person, color: Colors.blue),
              ),
            ),
            SizedBox(height: 10),

            TextField(
              controller: phoneController,
              enabled: isEditing,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Phone Number",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone, color: Colors.blue),
              ),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 10),

            TextField(
              controller: addressController,
              enabled: isEditing,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Garage Address",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on, color: Colors.blue),
              ),
            ),
            SizedBox(height: 10),

            TextField(
              controller: workingHoursController,
              enabled: isEditing,
              style: TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Working Hours",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.access_time, color: Colors.blue),
              ),
            ),
            SizedBox(height: 20),

            // Skills Section
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Skills",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            SizedBox(height: 8),

            Wrap(
              spacing: 8,
              children: skills
                  .map(
                    (skill) => Chip(
                      label: Text(skill),
                      deleteIcon: isEditing ? Icon(Icons.close) : null,
                      onDeleted: isEditing ? () => removeSkill(skill) : null,
                      backgroundColor: Colors.blue.shade200,
                    ),
                  )
                  .toList(),
            ),
            SizedBox(height: 10),

            if (isEditing)
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: skillController,
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Add new skill",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: addSkill,
                    child: Text("Add"),
                  ),
                ],
              ),

            SizedBox(height: 30),

            // Show Save button only in edit mode
            if (isEditing)
              ElevatedButton.icon(
                onPressed: saveChanges,
                icon: Icon(Icons.save),
                label: Text("Save Changes"),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                ),
              )
            else
              OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Logged out successfully")),
                  );
                },
                icon: Icon(Icons.logout),
                label: Text("Logout"),
                style: OutlinedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50),
                  side: BorderSide(color: Colors.red),
                  foregroundColor: Colors.red,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
//profile