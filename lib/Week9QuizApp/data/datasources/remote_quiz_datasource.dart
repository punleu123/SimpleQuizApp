import '../../model/quiz.dart';

/// Remote data source for quiz data (API calls)
class QuizRemoteDataSource {
  /// Simulate API call to fetch quizzes
  Future<List<Quiz>> getQuizzes() async {
    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      // Simulate API response
      final quizzes = [
        Quiz(
          id: '1',
          question: 'What is the capital of France?',
          options: ['London', 'Berlin', 'Paris', 'Madrid'],
          correctAnswerIndex: 2,
          explanation: 'Paris is the capital and largest city of France.',
        ),
        Quiz(
          id: '2',
          question: 'Which planet is known as the Red Planet?',
          options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
          correctAnswerIndex: 1,
          explanation: 'Mars is often called the Red Planet.',
        ),
      ];

      return quizzes;
    } catch (e) {
      throw Exception('Failed to fetch quizzes from remote: $e');
    }
  }

  /// Simulate API call to fetch quiz by id
  Future<Quiz> getQuizById(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 800));
      // Simulate API response
      return Quiz(
        id: id,
        question: 'Sample Question',
        options: ['Option 1', 'Option 2', 'Option 3', 'Option 4'],
        correctAnswerIndex: 0,
      );
    } catch (e) {
      throw Exception('Failed to fetch quiz from remote: $e');
    }
  }

  /// Simulate API call to submit quiz result
  Future<void> submitResult(Quiz quiz, int selectedAnswerIndex) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));
      print('Result submitted for quiz ${quiz.id}');
    } catch (e) {
      throw Exception('Failed to submit result: $e');
    }
  }
}
