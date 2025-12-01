import 'dart:convert';
import 'package:flutter/services.dart';
import '../../model/quiz.dart';

class QuizJsonRepository {
  static const String _assetsPath = 'assets/data/quizzes.json';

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
    try {
      final quizzes = await getQuizzes();
      return quizzes.firstWhere(
        (quiz) => quiz.id == id,
        orElse: () => throw Exception('Quiz with id $id not found'),
      );
    } catch (e) {
      throw Exception('Error fetching quiz by id: $e');
    }
  }

  Future<List<Quiz>> getQuizzesByCount(int count) async {
    try {
      final quizzes = await getQuizzes();
      return quizzes.take(count).toList();
    } catch (e) {
      throw Exception('Error fetching quizzes by count: $e');
    }
  }
}
