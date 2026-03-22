// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../views/bai3_screen.dart';

class Bai3App extends StatelessWidget {
  const Bai3App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Bai3Screen(),
    );
  }
}