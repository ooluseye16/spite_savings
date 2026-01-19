import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const SpiteSavingsApp());
}

class SpiteSavingsApp extends StatelessWidget {
  const SpiteSavingsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spite Savings',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B4CE6),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'SF Pro Display',
      ),
      home: const HomeScreen(),
    );
  }
}
