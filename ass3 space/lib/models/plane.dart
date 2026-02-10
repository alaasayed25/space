import 'package:flutter/material.dart';
class Planet {
  final String name;
  final String imagePath;
  final Color planetColor;
  Planet({
    required this.name,
    required this.imagePath,
    required this.planetColor,
  });
  static List<Planet> getPlanets() {
    return [
      Planet(
        name: 'Earth',
        imagePath: 'assets/images/earth.png',
        planetColor: Colors.blue,
      ),
      Planet(
        name: 'Jupiter',
        imagePath: 'assets/images/jupiter.png',
        planetColor: Colors.orange,
      ),
      Planet(
        name: 'Mercury',
        imagePath: 'assets/images/mars.png',
        planetColor: Colors.grey,
      ),
    ];
  }
}