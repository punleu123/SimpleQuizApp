import '../../model/quiz.dart';

class QuizMockRepository {
  static final List<Quiz> _quizzes = [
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
      explanation:
          'Mars is often called the Red Planet due to its reddish appearance.',
    ),
    Quiz(
      id: '3',
      question: 'What is the largest ocean on Earth?',
      options: [
        'Atlantic Ocean',
        'Indian Ocean',
        'Arctic Ocean',
        'Pacific Ocean',
      ],
      correctAnswerIndex: 3,
      explanation:
          'The Pacific Ocean is the largest ocean, covering more than 46% of Earth\'s water surface.',
    ),
    Quiz(
      id: '4',
      question: 'Who wrote Romeo and Juliet?',
      options: [
        'Jane Austen',
        'William Shakespeare',
        'Mark Twain',
        'Charles Dickens',
      ],
      correctAnswerIndex: 1,
      explanation:
          'William Shakespeare wrote this famous tragedy in the late 16th century.',
    ),
    Quiz(
      id: '5',
      question: 'What is the chemical symbol for Gold?',
      options: ['Go', 'Gd', 'Au', 'Ag'],
      correctAnswerIndex: 2,
      explanation:
          'Au is the chemical symbol for Gold, derived from its Latin name "Aurum".',
    ),
  ];

  Future<List<Quiz>> getQuizzes() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _quizzes;
  }

  Future<Quiz> getQuizById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _quizzes.firstWhere((quiz) => quiz.id == id);
  }
}
