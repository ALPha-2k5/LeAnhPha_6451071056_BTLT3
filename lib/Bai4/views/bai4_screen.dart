// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../models/bai4_model.dart';
import '../utils/bai4_utils.dart';
import '../widget/counter_display_widget.dart';
import '../widget/tap_button_widget.dart';

class Bai4Screen extends StatefulWidget {
  const Bai4Screen({super.key});

  @override
  State<Bai4Screen> createState() => _Bai4ScreenState();
}

class _Bai4ScreenState extends State<Bai4Screen>
    with SingleTickerProviderStateMixin {
  Bai4Model _model = const Bai4Model();
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _increment() {
    _controller.forward().then((_) => _controller.reverse());
    setState(() => _model = _model.increment());

    if (Bai4Utils.isMilestone(_model.count)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            Bai4Utils.getMilestoneMessage(_model.count),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          backgroundColor: const Color(0xFFFF9F43),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _reset() {
    setState(() => _model = _model.reset());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF9F43),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
        title: const Column(
          children: [
            Text(
              'Tap Counter',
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
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            onPressed: _reset,
            tooltip: 'Reset',
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CounterDisplayWidget(
              count: _model.count,
              scaleAnimation: _scaleAnim,
            ),
            const SizedBox(height: 48),
            TapButtonWidget(
              onTap: _increment,
              onReset: _reset,
            ),
          ],
        ),
      ),
    );
  }
}