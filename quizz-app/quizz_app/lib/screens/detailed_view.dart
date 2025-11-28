import 'package:flutter/material.dart';
import '../models/category.dart';
import 'score_view.dart';

class DetailedView extends StatefulWidget {
  final Category category;

  const DetailedView({super.key, required this.category});

  @override
  State<DetailedView> createState() => _DetailedViewState();
}

class _DetailedViewState extends State<DetailedView> {
  int currentQuestion = 0;
  int score = 0;
  bool? lastAnswerCorrect;

  void checkAnswer(bool userAnswer) {
    bool correct = widget.category.questions[currentQuestion].answer == userAnswer;
    setState(() {
      lastAnswerCorrect = correct;
      if (correct) score++;
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      if (currentQuestion < widget.category.questions.length - 1) {
        setState(() {
          currentQuestion++;
          lastAnswerCorrect = null;
        });
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => ScoreView(
              score: score,
              total: widget.category.questions.length,
            ),
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final question = widget.category.questions[currentQuestion];
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(widget.category.imageUrl, height: 200, fit: BoxFit.cover),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              question.question,
              style: const TextStyle(fontSize: 22),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: lastAnswerCorrect == true
                  ? Colors.green
                  : lastAnswerCorrect == false
                      ? Colors.red
                      : Colors.blue,
            ),
            onPressed: () => checkAnswer(true),
            child: const Text('True'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: lastAnswerCorrect == false
                  ? Colors.green
                  : lastAnswerCorrect == true
                      ? Colors.red
                      : Colors.blue,
            ),
            onPressed: () => checkAnswer(false),
            child: const Text('False'),
          ),
          const SizedBox(height: 20),
          Text(
            'Question ${currentQuestion + 1} / ${widget.category.questions.length}',
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
