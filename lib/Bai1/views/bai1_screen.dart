// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../models/bai1_model.dart';
import '../utils/bai1_utils.dart';
import '../widget/tap_box_widget.dart';

class Bai1Screen extends StatelessWidget {
  const Bai1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    const model = Bai1Model();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6C63FF),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
        title: Column(
          children: [
            Text(
              model.title,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const Text(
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
              'Tap vào ô bên dưới!',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 32),
            TapBoxWidget(
              onTap: () =>
                  Bai1Utils.showTapSnackBar(context, model.snackBarMessage),
            ),
          ],
        ),
      ),
    );
  }
}