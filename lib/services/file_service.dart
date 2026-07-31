import 'dart:convert';
import 'dart:io';

import '../models/questions.dart';
import '../utils/constants.dart';

class FileService {
  Future<List<Question>> loadQuestions() async {
    try {
      final file = File(questionsFile);

      if (!await file.exists()) {
        throw Exception("questions.json file not found.");
      }

      final jsonString = await file.readAsString();

      final List<dynamic> jsonData = jsonDecode(jsonString);

      return jsonData
          .map((item) => Question.fromJson(item))
          .toList();
    } catch (e) {
      print("Error loading questions: $e");
      return [];
    }
  }
}