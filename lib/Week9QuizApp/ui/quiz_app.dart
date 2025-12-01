import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/question_screen.dart';
import 'screens/result_screen.dart';
import '../model/quiz.dart';

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  int _currentScreen = 0; // 0: Welcome, 1: Question, 2: Result
  int _finalScore = 0;
  List<QuestionAnswer> _userAnswers = [];
  late List<Quiz> _quizzes;

  @override
  void initState() {
    super.initState();
    _loadQuizzes();
  }

  void _loadQuizzes() {
    _quizzes = [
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
        explanation: 'The Pacific Ocean is the largest ocean.',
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
        explanation: 'William Shakespeare wrote this famous tragedy.',
      ),
      Quiz(
        id: '5',
        question: 'What is the chemical symbol for Gold?',
        options: ['Go', 'Gd', 'Au', 'Ag'],
        correctAnswerIndex: 2,
        explanation: 'Au is the chemical symbol for Gold.',
      ),
    ];
  }

  void _startQuiz() {
    setState(() {
      _currentScreen = 1;
      _userAnswers = [];
      _finalScore = 0;
    });
  }

  void _showResults(int score, List<QuestionAnswer> answers) {
    setState(() {
      _currentScreen = 2;
      _finalScore = score;
      _userAnswers = answers;
    });
  }

  void _restartQuiz() {
    setState(() {
      _currentScreen = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quiz Master',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home:
          _currentScreen == 0
              ? WelcomeScreen(onStart: _startQuiz)
              : _currentScreen == 1
              ? QuestionScreen(quizzes: _quizzes, onFinish: _showResults)
              : ResultScreen(
                finalScore: _finalScore,
                userAnswers: _userAnswers,
                onRestart: _restartQuiz,
              ),
    );
  }
}
