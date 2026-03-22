// MSSV: 6451071056
import 'package:flutter/material.dart';

class Bai2Model {
  final bool isBlue;

  const Bai2Model({this.isBlue = true});

  Color get currentColor => isBlue ? Colors.blue : Colors.red;
  Color get nextColor => isBlue ? Colors.red : Colors.blue;
  String get currentLabel => isBlue ? 'Blue' : 'Red';
  String get nextLabel => isBlue ? 'Red' : 'Blue';

  Bai2Model toggle() => Bai2Model(isBlue: !isBlue);
}