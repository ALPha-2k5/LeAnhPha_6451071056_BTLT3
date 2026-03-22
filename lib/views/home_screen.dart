// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../Bai1/views/bai1_screen.dart';
import '../Bai2/views/bai2_screen.dart';
import '../Bai3/views/bai3_screen.dart';
import '../Bai4/views/bai4_screen.dart';
import '../Bai5/views/bai5_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Map<String, dynamic>> exercises = [
    {
      'title': 'Bài 1',
      'subtitle': 'Tap cơ bản',
      'description': 'Tap vào Container → hiện SnackBar',
      'icon': Icons.touch_app_rounded,
      'color': Color(0xFF6C63FF),
    },
    {
      'title': 'Bài 2',
      'subtitle': 'Double Tap đổi màu',
      'description': 'Double tap → đổi màu Blue ↔ Red',
      'icon': Icons.color_lens_rounded,
      'color': Color(0xFFFF6584),
    },
    {
      'title': 'Bài 3',
      'subtitle': 'Long Press thông báo',
      'description': 'Nhấn giữ Card → hiện SnackBar',
      'icon': Icons.pan_tool_rounded,
      'color': Color(0xFF43C6AC),
    },
    {
      'title': 'Bài 4',
      'subtitle': 'Đếm số lần Tap',
      'description': 'Tap nút → tăng bộ đếm',
      'icon': Icons.countertops_rounded,
      'color': Color(0xFFFF9F43),
    },
    {
      'title': 'Bài 5',
      'subtitle': 'Pointer Events',
      'description': 'Chạm màn hình → hiển thị tọa độ X/Y',
      'icon': Icons.gps_fixed_rounded,
      'color': Color(0xFF5F27CD),
    },
  ];

  void _navigate(BuildContext context, int index) {
    final screens = [
      const Bai1Screen(),
      const Bai2Screen(),
      const Bai3Screen(),
      const Bai4Screen(),
      const Bai5Screen(),
    ];
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screens[index]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C63FF),
        centerTitle: true,
        elevation: 0,
        title: const Column(
          children: [
            Text(
              'Gesture Exercises',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            Text(
              'MSSV: 6451071056',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 20,
                letterSpacing: 1.2,
              ),
            ),
          ],
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          final ex = exercises[index];
          return _ExerciseCard(
            title: ex['title'] as String,
            subtitle: ex['subtitle'] as String,
            description: ex['description'] as String,
            icon: ex['icon'] as IconData,
            color: ex['color'] as Color,
            onTap: () => _navigate(context, index),
          );
        },
      ),
    );
  }
}

class _ExerciseCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ExerciseCard({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 90,
              decoration: BoxDecoration(
                color: color,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  bottomLeft: Radius.circular(20),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: Colors.white, size: 28),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 4),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Icon(
                Icons.arrow_forward_ios_rounded,
                color: color.withOpacity(0.6),
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}