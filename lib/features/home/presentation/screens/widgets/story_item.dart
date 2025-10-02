import 'package:flutter/material.dart';
import 'package:social_network_app/gen/fonts.gen.dart';

class StoryItem extends StatelessWidget {
  const StoryItem({super.key, required this.label, this.add = false});

  final String label;
  final bool add;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                image: const DecorationImage(
                  image: NetworkImage("https://i.pravatar.cc/100"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (add)
              Positioned(
                right: -2,
                bottom: -2,
                child: Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF6C5DD3),
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 16),
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(
            fontFamily: FontFamily.poppins,
            color: Colors.white70,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
