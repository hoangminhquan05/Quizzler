import 'package:flutter/material.dart';

import 'question.dart';

void main() {
  runApp(const Quizzler());
}

const List<Question> questionBank = [
  Question('Trái Đất quay quanh Mặt Trời.', true),
  Question('Nước sôi ở 50°C ở điều kiện bình thường.', false),
  Question('Việt Nam có 63 tỉnh thành trước năm 2025.', true),
  Question('Cá voi là loài cá.', false),
  Question('Flutter do Google phát triển.', true),
  Question('Dart là ngôn ngữ lập trình của Microsoft.', false),
  Question('Một năm nhuận có 366 ngày.', true),
  Question('Mặt Trăng tự phát ra ánh sáng.', false),
];

class Quizzler extends StatelessWidget {
  const Quizzler({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.grey.shade900,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: QuizPage(),
          ),
        ),
      ),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<Icon> scoreKeeper = [];

  int questionNumber = 0;

  void checkAnswer(bool userPickedAnswer) {
    final correctAnswer = questionBank[questionNumber].questionAnswer;

    setState(() {
      if (userPickedAnswer == correctAnswer) {
        scoreKeeper.add(const Icon(Icons.check, color: Colors.green));
      } else {
        scoreKeeper.add(const Icon(Icons.close, color: Colors.red));
      }

      if (questionNumber < questionBank.length - 1) {
        questionNumber++;
      } else {
        questionNumber = 0;
        scoreKeeper = [];
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 5,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Center(
              child: Text(
                questionBank[questionNumber].questionText,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 25, color: Colors.white),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
              onPressed: () => checkAnswer(true),
              child: const Text('Đúng', style: TextStyle(fontSize: 20)),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () => checkAnswer(false),
              child: const Text('Sai', style: TextStyle(fontSize: 20)),
            ),
          ),
        ),
        SizedBox(height: 30, child: Row(children: scoreKeeper)),
      ],
    );
  }
}
