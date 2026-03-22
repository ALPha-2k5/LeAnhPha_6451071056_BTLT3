// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../views/bai4_screen.dart';

class Bai4App extends StatelessWidget {
  const Bai4App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Bai4Screen(),
    );
  }
}