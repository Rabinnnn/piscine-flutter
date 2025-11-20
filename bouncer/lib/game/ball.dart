import 'package:flutter/material.dart';
import 'paddle.dart';
import 'brick.dart';

class Ball {
  double x = 200;
  double y = 300;
  double dx = 3;
  double dy = -3;
  final double radius = 10;

  void update(Paddle paddle, List<Brick> bricks, Size screen) {
    x += dx;
    y += dy;

    if (x <= 0 || x >= screen.width) dx *= -1;
    if (y <= 0) dy *= -1;

    if (y >= screen.height) reset();

    if (Rect.fromCircle(center: Offset(x, y), radius: radius)
        .overlaps(paddle.rect)) {
      dy *= -1;
    }

    bricks.removeWhere((brick) {
      if (brick.rect
          .overlaps(Rect.fromCircle(center: Offset(x, y), radius: radius))) {
        dy *= -1;
        return true;
      }
      return false;
    });
  }

  void reset() {
    x = 200;
    y = 300;
    dx = 3;
    dy = -3;
  }
}
