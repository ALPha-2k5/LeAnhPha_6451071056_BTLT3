// MSSV: 6451071056
import 'package:flutter/material.dart';

class TapButtonWidget extends StatelessWidget {
  final VoidCallback onTap;
  final VoidCallback onReset;

  const TapButtonWidget({
    super.key,
    required this.onTap,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.touch_app_rounded, size: 24),
          label: const Text(
            'Tap Here',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.5,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF9F43),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50),
            ),
            elevation: 8,
            shadowColor: const Color(0xFFFF9F43).withOpacity(0.4),
          ),
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: onReset,
          child: Text(
            'Reset Counter',
            style: TextStyle(color: Colors.grey[500], fontSize: 14),
          ),
        ),
      ],
    );
  }
}