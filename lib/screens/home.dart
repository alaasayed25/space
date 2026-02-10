import 'package:flutter/material.dart';
import 'package:space/models/plane.dart';
import 'package:space/widget/custom_red_button.dart';
import 'package:space/widget/navigation_arrow.dart';
import 'package:space/models/planet_details_screen.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final List<Planet> planets = Planet.getPlanets();
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Column(
        children: [
          const SizedBox(height: 100),
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: planets.length,
              onPageChanged: (index) {
                setState(() => _currentPage = index);
              },
              itemBuilder: (context, index) {
                return Image.asset(planets[index].imagePath);
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              NavigationArrow(icon: Icons.arrow_back, onPressed: () => _pageController.previousPage(duration: Duration(milliseconds: 300), curve: Curves.ease)),
              const SizedBox(width: 20),
              Text(planets[_currentPage].name, style: TextStyle(color: Colors.white, fontSize: 24)), // عرض الاسم
              const SizedBox(width: 20),
              NavigationArrow(icon: Icons.arrow_forward, onPressed: () => _pageController.nextPage(duration: Duration(milliseconds: 300), curve: Curves.ease)),
            ],
          ),
          const SizedBox(height: 40),
          CustomRedButton(
            label: "Explore ${planets[_currentPage].name}",
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PlanetDetailsScreen()),
              );
            },
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}