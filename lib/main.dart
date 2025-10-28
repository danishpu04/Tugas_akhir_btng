import 'package:flutter/material.dart';
import 'pages/signupPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins', // tambahkan ini biar seluruh app pakai font Poppins
      ),
      home: const SignupPage(), // halaman pertama
    );
  }
}
