import 'package:flutter/material.dart';
import 'category_screen.dart';

class ScoreView extends StatelessWidget {
  final int score;
  final int total;

  const ScoreView({super.key, required this.score, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Score')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You scored $score out of $total!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const CategoryScreen()),
                  (route) => false,
                );
              },
              child: const Text('Go Back to Categories'),
            ),
          ],
        ),
      ),
    );
  }
}
