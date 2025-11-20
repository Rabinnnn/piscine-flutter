import 'package:flutter/material.dart';
import 'paddle.dart';
import 'ball.dart';
import 'brick.dart';

class GameController extends ChangeNotifier {
  late Paddle paddle;
  late Ball ball;
  List<Brick> bricks = [];

  late AnimationController _loop;
  double tilt = 0;
  Size? screenSize;

  GameController() {
    paddle = Paddle();
    ball = Ball();
    bricks = List.generate(
      20,
      (i) => Brick(x: (i % 5) * 70.0 + 20, y: (i ~/ 5) * 30.0 + 50),
    );
  }

  void startGameLoop({required TickerProvider tickerProvider}) {
    _loop = AnimationController(
      vsync: tickerProvider,
      duration: const Duration(milliseconds: 16),
    )..addListener(_update);

    _loop.repeat();
  }

  void updateTilt(double x) {
    tilt = x * -1;
  }

  void _update() {
    if (screenSize == null) return;

    paddle.update(tilt, screenSize!);
    ball.update(paddle, bricks, screenSize!);

    notifyListeners();
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }
}
