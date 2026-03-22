// MSSV: 6451071056
import 'package:flutter/material.dart';

class LongPressCardWidget extends StatelessWidget {
  final String cardText;
  final String hintText;
  final VoidCallback onLongPress;

  const LongPressCardWidget({
    super.key,
    required this.cardText,
    required this.hintText,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPress: onLongPress,
      child: Card(
        elevation: 10,
        shadowColor: const Color(0xFF43C6AC).withOpacity(0.3),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        child: Container(
          width: 280,
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF43C6AC), Color(0xFF191654)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.pan_tool_rounded, color: Colors.white, size: 56),
              const SizedBox(height: 20),
              Text(
                cardText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                hintText,
                style: const TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}