import 'package:flutter/material.dart';
import 'package:flutter_application_1/loginscreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SignupPage extends StatefulWidget {
  final String role; // Receive role from login
  const SignupPage({super.key, required this.role});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  // Text Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _workshopController = TextEditingController();
  final _locationController = TextEditingController();

  final _auth = FirebaseAuth.instance;
  bool _loading = false;

  // Sign up function
  Future<void> _signup() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final pass = _passwordController.text.trim();
    final confirm = _confirmController.text.trim();

    if (name.isEmpty ||
        email.isEmpty ||
        phone.isEmpty ||
        pass.isEmpty ||
        confirm.isEmpty) {
      _showSnack("Please fill all fields");
      return;
    }

    if (pass != confirm) {
      _showSnack("Passwords do not match");
      return;
    }

    setState(() => _loading = true);

    try {
      // Create user with Firebase
      UserCredential userCred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: pass,
      );

      // Store extra user info in Firestore
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCred.user!.uid)
          .set({
            'name': name,
            'email': email,
            'phone': phone,
            'role': widget.role,
            if (widget.role == "Mechanic") ...{
              'workshopName': _workshopController.text.trim(),
              'location': _locationController.text.trim(),
            },
            'createdAt': Timestamp.now(),
          });

      _showSnack("Signup successful!");
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      );
    } on FirebaseAuthException catch (e) {
      _showSnack(e.message ?? "Signup failed");
    } catch (e) {
      _showSnack("Something went wrong");
    }

    setState(() => _loading = false);
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: Colors.pinkAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sh = MediaQuery.of(context).size.height;
    final sw = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sw * 0.06,
            vertical: sh * 0.06,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: sh * 0.05),

              // Title
              Text(
                "Create Account",
                style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: sh * 0.01),
              Text(
                "Register as ${widget.role}",
                style: TextStyle(color: Colors.grey[300], fontSize: 18),
              ),
              SizedBox(height: sh * 0.03),

              // Input fields
              _inputField(Icons.person_outline, "Full Name", _nameController),
              SizedBox(height: sh * 0.02),
              _inputField(Icons.email_outlined, "Email", _emailController),
              SizedBox(height: sh * 0.02),
              _inputField(Icons.phone_outlined, "Phone", _phoneController),
              SizedBox(height: sh * 0.02),
              _inputField(
                Icons.lock_outline,
                "Password",
                _passwordController,
                obscure: true,
              ),
              SizedBox(height: sh * 0.02),
              _inputField(
                Icons.lock_outline,
                "Confirm Password",
                _confirmController,
                obscure: true,
              ),
              SizedBox(height: sh * 0.02),

              // Extra fields for mechanic only
              if (widget.role == "Mechanic") ...[
                _inputField(
                  Icons.business_outlined,
                  "Workshop Name",
                  _workshopController,
                ),
                SizedBox(height: sh * 0.02),
                _inputField(
                  Icons.location_on_outlined,
                  "Location",
                  _locationController,
                ),
                SizedBox(height: sh * 0.02),
              ],

              SizedBox(height: sh * 0.03),

              // Register Button with gradient
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 4,
                    shadowColor: Colors.pinkAccent.withOpacity(0.4),
                  ),
                  onPressed: _loading ? null : _signup,
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.pinkAccent, Colors.orangeAccent],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      child:
                          _loading
                              ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                              : Text(
                                "Register",
                                style: GoogleFonts.poppins(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: sh * 0.02),
            ],
          ),
        ),
      ),
    );
  }

  Widget _inputField(
    IconData icon,
    String hint,
    TextEditingController controller, {
    bool obscure = false,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      style: const TextStyle(color: Colors.white, fontSize: 18),
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.grey[400]),
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey[400]),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
