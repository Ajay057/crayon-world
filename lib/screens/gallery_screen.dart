import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/coloring_state.dart';
import 'game_screen.dart';
import 'masterpiece_screen.dart';

class GalleryScreen extends StatelessWidget {
  final List<Map<String, String>> levels = [
    {'name': 'Happy Cat', 'asset': 'assets/images/cat.svg'},
    {'name': 'Shining Sun', 'asset': 'assets/images/sun.svg'},
    {'name': 'Cozy House', 'asset': 'assets/images/house.svg'},
    {'name': 'Tasty Apple', 'asset': 'assets/images/apple.svg'},
    {'name': 'Christmas Tree', 'asset': 'assets/images/tree.svg'},
    {'name': 'Fast Car', 'asset': 'assets/images/car.svg'},
    {'name': 'Space Rocket', 'asset': 'assets/images/rocket.svg'},
    {'name': 'Butterfly', 'asset': 'assets/images/butterfly.svg'},
    {'name': 'Yummy Pizza', 'asset': 'assets/images/pizza.svg'},
    {'name': 'Ice Cream', 'asset': 'assets/images/icecream.svg'},
    {'name': 'Birthday Cake', 'asset': 'assets/images/cake.svg'},
    {'name': 'Sailing Boat', 'asset': 'assets/images/boat.svg'},
    {'name': 'Pretty Flower', 'asset': 'assets/images/flower.svg'},
    {'name': 'Shiny Star', 'asset': 'assets/images/star.svg'},
    {'name': 'Crescent Moon', 'asset': 'assets/images/moon.svg'},
    {'name': 'Balloon', 'asset': 'assets/images/balloon.svg'},
    {'name': 'Football', 'asset': 'assets/images/football.svg'},
    {'name': 'Guitar', 'asset': 'assets/images/guitar.svg'},
  ];

  GalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Crayon World", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.collections, color: Colors.orange),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MasterpieceScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Pick a picture to color!", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87)),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.85,
                ),
                itemCount: levels.length,
                itemBuilder: (context, index) {
                  final level = levels[index];
                  return GestureDetector(
                    onTap: () {
                      final state = Provider.of<ColoringState>(context, listen: false);
                      state.selectPage(level['asset']!);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => GameScreen(assetPath: level['asset']!)),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.orange.withOpacity(0.2), width: 2),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.palette, size: 60, color: Colors.orange),
                          const SizedBox(height: 10),
                          Text(level['name']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
