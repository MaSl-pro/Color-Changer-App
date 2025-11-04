import 'dart:math';
import 'package:flutter/material.dart';

class GradientContainer extends StatefulWidget {
  const GradientContainer({super.key});

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  Random random = Random();

  List<int> red = [200, 60, 60];
  List<int> green = [60, 200, 60];
  List<int> blue = [60, 60, 200];

  List<int> color1RGB = [200, 60, 60];
  List<int> color2RGB = [60, 60, 200];

  final List<Alignment> beginAlignments = [
    Alignment.topCenter,
    Alignment.centerLeft,
    Alignment.topLeft,
    Alignment.topRight,
  ];

  final List<Alignment> endAlignments = [
    Alignment.bottomCenter,
    Alignment.centerRight,
    Alignment.bottomRight,
    Alignment.bottomLeft,
  ];

  int currentDirectionIndex = 0;

  List<int> getRandomizedColor(List<int> base) {
    return [
      (base[0] + random.nextInt(50) - 25).clamp(0, 255),
      (base[1] + random.nextInt(50) - 25).clamp(0, 255),
      (base[2] + random.nextInt(50) - 25).clamp(0, 255),
    ];
  }

  final List<String> directionNames = [
    "Vertical",
    "Horizontal",
    "Left-Right",
    "Right-Left",
  ];

  void changeColor() {
    setState(() {
      color1RGB = getRandomizedColor(red);
      color2RGB = getRandomizedColor(blue);
    });
  }

  void changeDirection() {
    setState(() {
      currentDirectionIndex =
          (currentDirectionIndex + 1) % beginAlignments.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    Color color1 = Color.fromARGB(
      255,
      color1RGB[0],
      color1RGB[1],
      color1RGB[2],
    );
    Color color2 = Color.fromARGB(
      255,
      color2RGB[0],
      color2RGB[1],
      color2RGB[2],
    );

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: beginAlignments[currentDirectionIndex],
            end: endAlignments[currentDirectionIndex],
            colors: [color1, color2],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Color 1: R:${color1RGB[0]} G:${color1RGB[1]} B:${color1RGB[2]}',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            const SizedBox(height: 10),
            const SizedBox(height: 50),
            ElevatedButton(
              onPressed: changeColor,
              child: const Text('Change Color'),
            ),
            SizedBox(height: 20),
            Text(
              'Direction: ${directionNames[currentDirectionIndex]}',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            SizedBox(height: 20),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: changeDirection,
              child: const Text('Change Direction'),
            ),
          ],
        ),
      ),
    );
  }
}
