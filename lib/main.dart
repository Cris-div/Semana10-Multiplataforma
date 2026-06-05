import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const PrimeVideoApp());
}

class PrimeVideoApp extends StatelessWidget {
  const PrimeVideoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Prime Video',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F171E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F171E),
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}