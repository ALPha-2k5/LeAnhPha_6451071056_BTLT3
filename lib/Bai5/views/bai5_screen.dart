// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../models/bai5_model.dart';
import '../widget/coord_box_widget.dart';
import '../widget/touch_area_widget.dart';

class Bai5Screen extends StatefulWidget {
  const Bai5Screen({super.key});

  @override
  State<Bai5Screen> createState() => _Bai5ScreenState();
}

class _Bai5ScreenState extends State<Bai5Screen> {
  Bai5Model _model = const Bai5Model();

  void _onPointerDown(PointerEvent event) {
    setState(() {
      _model = _model.copyWith(
        x: event.position.dx,
        y: event.position.dy,
        isTouching: true,
      );
    });
  }

  void _onPointerMove(PointerEvent event) {
    setState(() {
      _model = _model.copyWith(
        x: event.position.dx,
        y: event.position.dy,
      );
    });
  }

  void _onPointerUp(PointerEvent event) {
    setState(() {
      _model = _model.copyWith(isTouching: false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF5F27CD),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
        title: const Column(
          children: [
            Text(
              'Pointer Events',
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
      body: Column(
        children: [
          // Coordinate panel
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
            color: Colors.white,
            child: Column(
              children: [
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _model.isTouching
                        ? const Color(0xFF5F27CD)
                        : Colors.grey,
                  ),
                  child: Text(_model.statusLabel),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CoordBoxWidget(label: 'X', value: _model.xDisplay),
                    CoordBoxWidget(label: 'Y', value: _model.yDisplay),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, thickness: 1),

          //Touch area
          Expanded(
            child: TouchAreaWidget(
              model: _model,
              onPointerDown: _onPointerDown,
              onPointerMove: _onPointerMove,
              onPointerUp: _onPointerUp,
            ),
          ),
        ],
      ),
    );
  }
}