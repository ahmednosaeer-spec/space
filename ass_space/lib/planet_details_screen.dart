// lib/screens/planet_details_screen.dart
import 'package:flutter/material.dart';

class PlanetDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> planetData;

  const PlanetDetailsScreen({
    super.key,
    required this.planetData,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0E0E),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
              child: Container(
                height: 140,
                width: double.infinity,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/bac2.png"),
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                planetData['name'] ?? 'Planet',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      blurRadius: 10,
                      color: Colors.black,
                      offset: Offset(2, 2),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Positioned(
            top: 140,
            left: 0,
            right: 0,
            bottom: 0,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 0, left: 25, right: 25),
                    width: double.infinity,
                    child: Text(
                      planetData['title'] ?? 'Planet Description',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.95),
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        fontStyle: FontStyle.italic,
                        shadows: const [
                          Shadow(
                            blurRadius: 6,
                            color: Colors.black,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Container(
                    margin: const EdgeInsets.only(top: 30),
                    width: 250,
                    height: 250,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(9),
                      child: Image.asset(
                        'assets/images/${planetData['image']}',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'About',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 15),

                        Text(
                          planetData['description'] ?? '',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 16,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: Column(
                      children: [
                        _buildInfoItem(
                          icon: Icons.wb_sunny,
                          title: 'Distance from Sun',
                          value: planetData['distanceFromSun'] ?? 'N/A',
                          unit: 'km',
                          color: Colors.orange,
                        ),
                        _buildInfoItem(
                          icon: Icons.access_time,
                          title: 'Length of Day',
                          value: planetData['dayLength'] ?? 'N/A',
                          unit: 'hours',
                          color: Colors.purpleAccent,
                        ),
                        _buildInfoItem(
                          icon: Icons.rotate_right,
                          title: 'Orbital Period',
                          value: planetData['orbitalPeriod'] ?? 'N/A',
                          unit: 'years',
                          color: Colors.yellow,
                        ),
                        _buildInfoItem(
                          icon: Icons.circle,
                          title: 'Radius',
                          value: planetData['radius'] ?? 'N/A',
                          unit: 'km',
                          color: Colors.blueAccent,
                        ),
                        _buildInfoItem(
                          icon: Icons.scale,
                          title: 'Mass',
                          value: planetData['mass'] ?? 'N/A',
                          unit: 'kg',
                          color: Colors.green,
                        ),
                        _buildInfoItem(
                          icon: Icons.arrow_downward,
                          title: 'Gravity',
                          value: planetData['gravity'] ?? 'N/A',
                          unit: 'm/s²',
                          color: Colors.redAccent,
                        ),
                        _buildInfoItem(
                          icon: Icons.area_chart,
                          title: 'Surface Area',
                          value: planetData['surfaceArea'] ?? 'N/A',
                          unit: 'km²',
                          color: Colors.tealAccent,
                        ),
                        const SizedBox(height: 80),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ), Positioned(
            top: 40,
            left: 15,
            child: Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: Color(0xFFEE403D),
                shape: BoxShape.circle,
                boxShadow: [
                ],
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white, size: 22),
                onPressed: () => Navigator.pop(context),
                padding: EdgeInsets.zero,
              ),
            ),
          ),

        ],
      ),
    );
  }
  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String value,
    required String unit,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.3),
              borderRadius: BorderRadius.circular(21),
              border: Border.all(
                color: color.withOpacity(0.3),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: value,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (unit.isNotEmpty) TextSpan(
                        text: ' $unit',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.6),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}