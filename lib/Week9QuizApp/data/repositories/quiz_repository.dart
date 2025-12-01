import '../../model/quiz.dart';

/// Abstract base class for quiz repositories
abstract class QuizRepository {
  Future<List<Quiz>> getQuizzes();
  Future<Quiz> getQuizById(String id);
  Future<List<Quiz>> getQuizzesByCount(int count);
}
