import 'package:flutter/material.dart';
import 'screens/halaman_login.dart'; // import halaman login

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(), // halaman pertama
    );
  }
}