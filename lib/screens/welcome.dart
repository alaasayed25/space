import 'package:flutter/material.dart';
import 'package:space/screens/home.dart';
import 'package:space/widget/custom_red_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        children: [

          Positioned(
            left: -200,
            top: MediaQuery.of(context).size.height * 0.1,
            child: Image.asset(
              'assets/images/mars.png',
              width: 600,
              fit: BoxFit.fitHeight,
            ),
          ),

          Container(color: Colors.black.withOpacity(0.1)),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 60.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Explore\nThe Universe',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 32),

                CustomRedButton(
                  label: "Explore",
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HomeScreen()),
                    );
                  },
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }
}