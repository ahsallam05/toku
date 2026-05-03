import 'package:flutter/material.dart';
import 'package:toku/models/number.dart';

// Phrase widget displays a phrase item in a card format
// Similar to Item but without images - uses a speech bubble icon instead
// Used for the Phrases screen
class Phrase extends StatelessWidget {
  const Phrase({Key? key, required this.number, required this.color})
      : super(key: key);
  final DataModel number;
  final Color color; // Category color for styling

  @override
  Widget build(BuildContext context) {
    return Container(
      // White card background
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      // Margin: 10px horizontal, 8px vertical
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      height: 90,
      child: Row(
        children: [
          // Left: Speech bubble icon in rounded box with category color
          Container(
            margin: const EdgeInsets.only(left: 8),
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              // Category color with 30% opacity
              color: color.withAlpha(77),
              borderRadius: BorderRadius.circular(12),
            ),
            // Center the icon
            child: Center(
              child: Text(
                '💬',
                style: const TextStyle(fontSize: 28),
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Center: Japanese and English names
          Expanded(
            child: Column(
              // Center text vertically
              mainAxisAlignment: MainAxisAlignment.center,
              // Align text to left
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Japanese name in bold dark brown
                Text(
                  number.jpName,
                  style: const TextStyle(
                    color: Color(0xff46322B),
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                // English name in grey
                Text(
                  number.enName,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          // Right: Circular play button with category color
          Container(
            margin: const EdgeInsets.only(right: 12),
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: () {
                number.playSound();
              },
              // White play icon
              icon: const Icon(
                Icons.play_arrow,
                size: 24,
                color: Colors.white,
              ),
              // Remove default padding
              padding: EdgeInsets.zero,
            ),
          ),
        ],
      ),
    );
  }
}
