import 'dart:io';

import '../utils/constants.dart';

class ScoreService {
  Future<void> saveScore(String name, int score, int total) async {
    try {
      final file = File(scoresFile);

      final result =
          'Name: $name | Score: $score/$total | Date: ${DateTime.now()}\n';

      await file.writeAsString(
        result,
        mode: FileMode.append,
      );
    } catch (e) {
      print("Error saving score: $e");
    }
  }

  Future<void> displayScores() async {
    try {
      final file = File(scoresFile);

      if (!await file.exists()) {
        print("\nNo scores available.");
        return;
      }

      final contents = await file.readAsString();

      print("\n===== PREVIOUS SCORES =====");
      print(contents);
    } catch (e) {
      print("Error reading scores: $e");
    }
  }
}