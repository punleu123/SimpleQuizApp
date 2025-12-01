/// Constants for the quiz app
class QuizConstants {
  // Quiz settings
  static const int totalQuestions = 10;
  static const int timePerQuestion = 30; // seconds

  // Scoring
  static const int maxScore = 100;
  static const double excellentPercentage = 80.0;
  static const double goodPercentage = 60.0;
  static const double fairPercentage = 40.0;

  // Animation durations
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration transitionDuration = Duration(milliseconds: 500);

  // Network
  static const int requestTimeout = 30; // seconds
  static const int retryCount = 3;

  // Storage keys
  static const String storageKeyResults = 'quiz_results';
  static const String storageKeyUser = 'quiz_user';
  static const String storageKeySettings = 'quiz_settings';

  // API endpoints (if using real API)
  static const String baseUrl = 'https://api.example.com';
  static const String quizzesEndpoint = '/quizzes';
  static const String resultsEndpoint = '/results';
}

class QuizMessages {
  static const String selectAnswer = 'Please select an answer';
  static const String loading = 'Loading quizzes...';
  static const String error = 'An error occurred';
  static const String retryMessage = 'Please try again';
  static const String noQuizzesAvailable = 'No quizzes available';
  static const String quizCompleted = 'Quiz completed!';
  static const String excellent = 'Excellent';
  static const String good = 'Good';
  static const String fair = 'Fair';
  static const String needsImprovement = 'Needs Improvement';
}
