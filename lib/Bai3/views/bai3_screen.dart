// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../models/bai3_model.dart';
import '../utils/bai3_utils.dart';
import '../widget/long_press_card_widget.dart';

class Bai3Screen extends StatelessWidget {
  const Bai3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    const model = Bai3Model();

    return Scaffold(
      backgroundColor: const Color(0xFFF0F0F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF43C6AC),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
        title: const Column(
          children: [
            Text(
              'Long Press Demo',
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
              'Nhấn và giữ vào Card bên dưới!',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 32),
            LongPressCardWidget(
              cardText: model.cardText,
              hintText: model.hintText,
              onLongPress: () =>
                  Bai3Utils.showLongPressSnackBar(context, model.snackBarMessage),
            ),
          ],
        ),
      ),
    );
  }
}