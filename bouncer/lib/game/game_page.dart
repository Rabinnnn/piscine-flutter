import 'package:flutter/material.dart';
import '../core/accelerometer_service.dart';
import 'game_controller.dart';
import '../widgets/game_canvas.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage>
    with SingleTickerProviderStateMixin {
  late GameController controller;
  final AccelerometerService accel = AccelerometerService();

  @override
  void initState() {
    super.initState();
    controller = GameController();
    accel.xAxisStream.listen((x) {
      controller.updateTilt(x);
    });

    controller.startGameLoop(tickerProvider: this);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: AnimatedBuilder(
        animation: controller,
        builder: (_, __) => GameCanvas(controller: controller),
      ),
    );
  }
}
