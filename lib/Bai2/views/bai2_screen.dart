// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../models/bai2_model.dart';
import '../widget/color_square_widget.dart';

class Bai2Screen extends StatefulWidget {
  const Bai2Screen({super.key});

  @override
  State<Bai2Screen> createState() => _Bai2ScreenState();
}

class _Bai2ScreenState extends State<Bai2Screen>
    with SingleTickerProviderStateMixin {
  Bai2Model _model = const Bai2Model();
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.88).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDoubleTap() {
    _controller.forward().then((_) => _controller.reverse());
    setState(() {
      _model = _model.toggle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF6584),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
        title: const Column(
          children: [
            Text(
              'Double Tap Demo',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              'MSSV: 6451071056',
              style: TextStyle(color: Colors.white70, fontSize: 20),
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Double tap để đổi màu!',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.circle, color: _model.currentColor, size: 14),
                const SizedBox(width: 6),
                Text(
                  _model.currentLabel,
                  style: TextStyle(
                    color: _model.currentColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, size: 14, color: Colors.grey),
                const SizedBox(width: 8),
                Icon(Icons.circle, color: _model.nextColor, size: 14),
                const SizedBox(width: 4),
                Text(
                  _model.nextLabel,
                  style: TextStyle(color: Colors.grey[500], fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 40),
            ColorSquareWidget(
              color: _model.currentColor,
              onDoubleTap: _onDoubleTap,
              scaleAnimation: _scaleAnim,
            ),
          ],
        ),
      ),
    );
  }
}