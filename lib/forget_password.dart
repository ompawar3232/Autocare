// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/loginscreen.dart';

// class ForgetPassword extends StatefulWidget {
//   const ForgetPassword({super.key});

//   @override
//   State<ForgetPassword> createState() => _ResetPasswordScreenState();
// }

// class _ResetPasswordScreenState extends State<ForgetPassword> {
//   bool isVisible = true;

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final sh = size.height;
//     final sw = size.width;
//    // final textScale = MediaQuery.of(context).textScaleFactor;

//     return Scaffold(
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage("assets/background_project.jpg"),
//             fit: BoxFit.cover,
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: EdgeInsets.symmetric(horizontal: sw * 0.06),
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
                 
                  
//                   // App Logo
//                   Image.asset(
//                     "assets/project_logo.png",
//                     height: sh * 0.18,
//                     width: sw * 0.5,
//                     fit: BoxFit.contain,
//                   ),
                 

//                   // Title
//                   Text(
//                     "Reset Your Password",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       fontSize: sw * 0.07, // scales with width
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                       letterSpacing: 0.8,
//                     ),
//                   ),
//                   SizedBox(height: sh * 0.015),

//                   // Subtitle
//                   Text(
//                     "The password must be different from before.",
//                     textAlign: TextAlign.center,
//                     style: TextStyle(
//                       color: Colors.grey[300],
//                       fontSize: sw * 0.045,
//                     ),
//                   ),
//                   SizedBox(height: sh * 0.08),

//                   // Password Field
//                   _buildPasswordField(
//                     context,
//                     "Password",
//                     isVisible,
//                     () {
//                       setState(() {
//                         isVisible = !isVisible;
//                       });
//                     },
//                   ),
//                   SizedBox(height: sh * 0.025),

//                   // Confirm Password Field
//                   _buildPasswordField(
//                     context,
//                     "Confirm Password",
//                     isVisible,
//                     () {
//                       setState(() {
//                         isVisible = !isVisible;
//                       });
//                     },
//                   ),

//                   SizedBox(height: sh * 0.15),

//                   // Continue Button
//                   GestureDetector(
//                     onTap: () {
//                       Navigator.of(context).pushAndRemoveUntil(
//                         MaterialPageRoute(
//                             builder: (context) => const LoginPage()),
//                         (route) => false,
//                       );
//                     },
//                     child: Container(
//                       height: sh * 0.065,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "Continue",
//                           style: TextStyle(
//                             color: Colors.black,
//                             fontSize: sw * 0.055,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: sh * 0.025),

//                   // Cancel Button
//                   GestureDetector(
//                     onTap: () => Navigator.pop(context),
//                     child: Container(
//                       height: sh * 0.065,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         color: Colors.grey[400],
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Center(
//                         child: Text(
//                           "Cancel",
//                           style: TextStyle(
//                             color: Colors.black,
//                             fontSize: sw * 0.055,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: sh * 0.04),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildPasswordField(
//       BuildContext context, String hint, bool isVisible, VoidCallback toggle) {
//     final sw = MediaQuery.of(context).size.width;
//     return TextField(
//       obscureText: isVisible,
//       style: TextStyle(fontSize: sw * 0.05, color: Colors.white),
//       cursorHeight: 25,
//       decoration: InputDecoration(
//         filled: true,
//         fillColor: Colors.white.withOpacity(0.1),
//         contentPadding:
//             EdgeInsets.symmetric(vertical: 15, horizontal: sw * 0.04),
//         prefixIcon: const Icon(Icons.lock, color: Colors.white70),
//         suffixIcon: IconButton(
//           onPressed: toggle,
//           icon: Icon(
//             isVisible ? Icons.visibility : Icons.visibility_off,
//             color: Colors.white70,
//           ),
//         ),
//         hintText: hint,
//         hintStyle:
//             TextStyle(color: Colors.grey[400], fontSize: sw * 0.045),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide(color: Colors.white70.withOpacity(0.6)),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide:
//               const BorderSide(color: Colors.white, width: 1.5),
//         ),
//       ),
//     );
//   }
// }
