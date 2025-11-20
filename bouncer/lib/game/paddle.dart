import 'package:flutter/material.dart';

class Paddle {
  double x = 150;
  final double width = 100;
  final double height = 20;

  void update(double tilt, Size screen) {
    x += tilt * 5;

    if (x < 0) x = 0;
    if (x + width > screen.width) x = screen.width - width;
  }

  Rect get rect => Rect.fromLTWH(x, 550, width, height);
}
