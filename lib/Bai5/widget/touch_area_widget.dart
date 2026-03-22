// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../models/bai5_model.dart';

class TouchAreaWidget extends StatelessWidget {
  final Bai5Model model;
  final void Function(PointerEvent) onPointerDown;
  final void Function(PointerEvent) onPointerMove;
  final void Function(PointerEvent) onPointerUp;

  const TouchAreaWidget({
    super.key,
    required this.model,
    required this.onPointerDown,
    required this.onPointerMove,
    required this.onPointerUp,
  });

  @override
  Widget build(BuildContext context) {
    return Listener(
      onPointerDown: onPointerDown,
      onPointerMove: onPointerMove,
      onPointerUp: onPointerUp,
      child: Container(
        width: double.infinity,
        color: const Color(0xFFF0F0F7),
        child: Stack(
          children: [
            // Placeholder hint
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.touch_app_rounded,
                    size: 72,
                    color: const Color(0xFF5F27CD).withOpacity(0.15),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Chạm vào đây',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF5F27CD).withOpacity(0.25),
                    ),
                  ),
                  Text(
                    'để xem tọa độ',
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color(0xFF5F27CD).withOpacity(0.18),
                    ),
                  ),
                ],
              ),
            ),

            // Floating coordinate tooltip
            if (model.isTouching)
              Positioned(
                left: model.x - 44,
                top: model.y - 90,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF5F27CD),
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF5F27CD).withOpacity(0.35),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Text(
                    model.coordLabel,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

            // Touch ripple circle
            if (model.isTouching)
              Positioned(
                left: model.x - 20,
                top: model.y - 20,
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF5F27CD).withOpacity(0.25),
                    border: Border.all(
                      color: const Color(0xFF5F27CD),
                      width: 2.5,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}