import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      appId: "1:131701845533:android:91f545742b70a22fc4a0f4",
      messagingSenderId: "131701845533",
      projectId: "autocare-635c4",
      apiKey: 'AIzaSyCwtYgZrirzITOFbxSp4WWDWOJ7-NZsz-A',
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen());
  }
}
