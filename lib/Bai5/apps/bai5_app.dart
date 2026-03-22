// MSSV: 6451071056
import 'package:flutter/material.dart';
import '../views/bai5_screen.dart';

class Bai5App extends StatelessWidget {
  const Bai5App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Bai5Screen(),
    );
  }
}