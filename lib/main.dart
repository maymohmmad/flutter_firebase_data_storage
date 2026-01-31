import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  options: const FirebaseOptions(
    apiKey: "1:556003365737:android:6ec11ab80593d77e60e3f8",
    appId: "YOUR_APP_10",
    messagingSenderId: "1075430149570",
    projectId: "ass4-88466",
    authDomain: "YOUR_AUTH_DOMAIN",
    storageBucket: "ass4-88466.firebasestorage.app",
    databaseURL: "https://app1-bfc52-default-rtdb.firebaseio.com",
    measurementId: "G-TM47FYX85X",
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Add element',
      home: HomeScreen(),
    );
  }
}