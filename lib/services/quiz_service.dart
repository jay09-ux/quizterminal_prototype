import 'dart:io';

import 'file_service.dart';
import 'score_service.dart';
import '../models/questions.dart';

class QuizService {
  final FileService _fileService = FileService();
  final ScoreService _scoreService = ScoreService();

  Future<void> startQuiz() async {
    print("\n===== SMART QUIZ APP =====\n");

    stdout.write("Enter your name: ");
    String? name = stdin.readLineSync();

    if (name == null || name.trim().isEmpty) {
      name = "Guest";
    }

    List<Question> questions = await _fileService.loadQuestions();

    if (questions.isEmpty) {
      print("No questions available.");
      return;
    }

    int score = 0;

    for (int i = 0; i < questions.length; i++) {
      Question q = questions[i];

      print("\nQuestion ${i + 1}");
      print(q.question);

      for (int j = 0; j < q.options.length; j++) {
        print("${j + 1}. ${q.options[j]}");
      }

      stdout.write("Enter your answer (1-4): ");
      String? input = stdin.readLineSync();

      int answer = int.tryParse(input ?? "") ?? 0;

      if (answer - 1 == q.answer) {
        print("Correct!");
        score++;
      } else {
        print(
          "Wrong! Correct answer: ${q.options[q.answer]}",
        );
      }
    }

    print("\n==========================");
    print("Quiz Completed!");
    print("Score: $score / ${questions.length}");
    print("==========================");

    await _scoreService.saveScore(
      name,
      score,
      questions.length,
    );

    print("\nScore saved successfully!");
  }
}