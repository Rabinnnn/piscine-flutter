import 'package:flutter/material.dart';
import '../game/game_controller.dart';

class GameCanvas extends StatelessWidget {
  final GameController controller;

  const GameCanvas({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    controller.screenSize ??= MediaQuery.of(context).size;

    return CustomPaint(
      size: MediaQuery.of(context).size,
      painter: _GamePainter(controller),
    );
  }
}

class _GamePainter extends CustomPainter {
  final GameController c;
  _GamePainter(this.c);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    // Ball
    paint.color = Colors.white;
    canvas.drawCircle(Offset(c.ball.x, c.ball.y), c.ball.radius, paint);

    // Paddle
    paint.color = Colors.blue;
    canvas.drawRect(c.paddle.rect, paint);

    // Bricks
    paint.color = Colors.red;
    for (var b in c.bricks) {
      canvas.drawRect(b.rect, paint);
    }
  }

  @override
  bool shouldRepaint(_) => true;
}
