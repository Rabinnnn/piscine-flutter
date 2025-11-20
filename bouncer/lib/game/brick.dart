import 'package:flutter/material.dart';

class Brick {
  double x, y;
  final double width = 60;
  final double height = 20;

  Brick({required this.x, required this.y});

  Rect get rect => Rect.fromLTWH(x, y, width, height);
}
