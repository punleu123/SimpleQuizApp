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
          'Mars is often called the Red Planet due to its reddish appearance caused by iron oxide on its surface.',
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
          'The Pacific Ocean is the largest ocean, covering more than 46% of Earths water surface.',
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
    Quiz(
      id: '6',
      question: 'What is the smallest country in the world?',
      options: ['Monaco', 'Liechtenstein', 'Vatican City', 'San Marino'],
      correctAnswerIndex: 2,
      explanation:
          'Vatican City is the smallest independent state in the world by both area and population.',
    ),
    Quiz(
      id: '7',
      question: 'Which element has the atomic number 1?',
      options: ['Helium', 'Hydrogen', 'Carbon', 'Nitrogen'],
      correctAnswerIndex: 1,
      explanation:
          'Hydrogen is the lightest and most abundant chemical element in the universe.',
    ),
    Quiz(
      id: '8',
      question: 'What year did the Titanic sink?',
      options: ['1912', '1915', '1920', '1905'],
      correctAnswerIndex: 0,
      explanation:
          'The RMS Titanic sank on April 15, 1912, after hitting an iceberg on its maiden voyage.',
    ),
    Quiz(
      id: '9',
      question: 'Who painted the Mona Lisa?',
      options: ['Michelangelo', 'Leonardo da Vinci', 'Raphael', 'Donatello'],
      correctAnswerIndex: 1,
      explanation:
          'Leonardo da Vinci painted the Mona Lisa during the Renaissance period.',
    ),
    Quiz(
      id: '10',
      question: 'What is the speed of light?',
      options: ['300,000 km/s', '150,000 km/s', '450,000 km/s', '600,000 km/s'],
      correctAnswerIndex: 0,
      explanation:
          'The speed of light in vacuum is approximately 299,792 kilometers per second.',
    ),
  ];

  Future<List<Quiz>> getQuizzes() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return _quizzes;
  }

  Future<Quiz> getQuizById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _quizzes.firstWhere(
      (quiz) => quiz.id == id,
      orElse: () => throw Exception('Quiz not found'),
    );
  }

  Future<List<Quiz>> getQuizzesByCount(int count) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _quizzes.take(count).toList();
  }
}
