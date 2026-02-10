import 'package:flutter/material.dart';
// تأكد أن المسار يبدأ بـ package:اسم_مشروعك/
import 'package:space/screens/welcome.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Space Explorer',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFEE403D),
        scaffoldBackgroundColor: const Color(0xFF0E0E0E),
        useMaterial3: true,
      ),

      home: const WelcomeScreen(),
    );
  }
}
