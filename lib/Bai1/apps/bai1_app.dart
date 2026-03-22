// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../views/bai1_screen.dart';

class Bai1App extends StatelessWidget {
  const Bai1App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Bai1Screen(),
    );
  }
}