import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const HotelApp());
}

class HotelApp extends StatelessWidget {
  const HotelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Hotel Reservation App",
      theme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.light
      ),
      home: LoginPage(),
    );
  }
}