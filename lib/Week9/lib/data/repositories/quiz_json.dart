import 'dart:convert';
import 'package:flutter/services.dart';
import '../../model/quiz.dart';

class QuizJsonRepository {
  static const String _assetsPath = 'assets/quizzes.json';

  Future<List<Quiz>> getQuizzes() async {
    try {
      final String jsonString = await rootBundle.loadString(_assetsPath);
      final List<dynamic> jsonData = jsonDecode(jsonString);
      return jsonData
          .map((item) => Quiz.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load quizzes from JSON: $e');
    }
  }

  Future<Quiz> getQuizById(String id) async {
    final quizzes = await getQuizzes();
    return quizzes.firstWhere((quiz) => quiz.id == id);
  }
}
