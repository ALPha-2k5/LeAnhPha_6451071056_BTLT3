// MSSV: 6451071056
import 'package:flutter/material.dart';

class CounterDisplayWidget extends StatelessWidget {
  final int count;
  final Animation<double> scaleAnimation;

  const CounterDisplayWidget({
    super.key,
    required this.count,
    required this.scaleAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 56, vertical: 36),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF9F43).withOpacity(0.2),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Tap count:',
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          ScaleTransition(
            scale: scaleAnimation,
            child: Text(
              '$count',
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFF9F43),
                height: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }
}