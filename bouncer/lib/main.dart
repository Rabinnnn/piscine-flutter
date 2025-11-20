import 'package:flutter/material.dart';
import 'game/game_page.dart';

void main() {
  runApp(const MyGameApp());
}

class MyGameApp extends StatelessWidget {
  const MyGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Accelerometer Breakout',
      home: const GamePage(),
    );
  }
}
