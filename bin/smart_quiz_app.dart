import 'dart:io';

import 'package:smart_quiz_app/services/quiz_service.dart';
import 'package:smart_quiz_app/services/score_service.dart';
import 'package:smart_quiz_app/utils/constants.dart';

Future<void> main() async {
  final QuizService quizService = QuizService();
  final ScoreService scoreService = ScoreService();

  while (true) {
    print("\n$appTitle");
    print("1. Start Quiz");
    print("2. View Previous Scores");
    print("3. Exit");

    stdout.write("\nEnter your choice: ");

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        await quizService.startQuiz();
        break;

      case '2':
        await scoreService.displayScores();
        break;

      case '3':
        print("\nThank you for using Smart Quiz App!");
        return;

      default:
        print("\nInvalid choice. Please try again.");
    }
  }
}
