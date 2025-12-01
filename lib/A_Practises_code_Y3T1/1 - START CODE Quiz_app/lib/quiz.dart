import 'dart:io';

class Question {
  final String title;
  final List<String> choices;
  final String goodChoice;
  final int points;

  Question({
    required this.title,
    required this.choices,
    required this.goodChoice,
    this.points = 1,
  });
}

class Answer {
  final Question question;
  final String answerChoice;

  Answer({required this.question, required this.answerChoice});

  bool isGood() => answerChoice == question.goodChoice;

  int getPointsEarned() => isGood() ? question.points : 0;
}

class Quiz {
  List<Question> questions;
  List<Answer> answers = [];

  Quiz({required this.questions});

  void addAnswer(Answer answer) => answers.add(answer);

  int getScoreInPoints() =>
      answers.fold(0, (sum, a) => sum + a.getPointsEarned());

  int getTotalPossiblePoints() => questions.fold(0, (sum, q) => sum + q.points);

  int getScoreInPercentage() {
    if (answers.isEmpty) return 0;
    return ((getScoreInPoints() / getTotalPossiblePoints()) * 100).toInt();
  }
}

class PlayerScore {
  final String name;
  final int score;

  PlayerScore({required this.name, required this.score});
}

void main() {
  print('--- Welcome to the Quiz ---\n');

  List<Question> questions = [
    Question(
      title: '3 + 3 = ?',
      choices: ['2', '3', '6'],
      goodChoice: '6',
      points: 50,
    ),
    Question(
      title: '2 + 2 = ?',
      choices: ['2', '4', '5'],
      goodChoice: '4',
      points: 50,
    ),
  ];

  Map<String, PlayerScore> playerScores = {};

  while (true) {
    stdout.write('Your name: ');
    String? name = stdin.readLineSync();

    if (name == null || name.trim().isEmpty) {
      print('--- Quiz Finished ---');
      break;
    }

    var quiz = Quiz(questions: questions);

    for (var q in questions) {
      print('Question: ${q.title} - (${q.points} points)');
      print('Choices: ${q.choices}');
      stdout.write('Your answer: ');
      String? ans = stdin.readLineSync() ?? '';
      quiz.addAnswer(Answer(question: q, answerChoice: ans));
      print('');
    }

    int scorePercent = quiz.getScoreInPercentage();
    int scorePoints = quiz.getScoreInPoints();

    print('$name, your score in percentage: $scorePercent %');
    print('$name, your score in points: $scorePoints\n');

    // Overwrite last score if player already exists
    playerScores[name] = PlayerScore(name: name, score: scorePercent);

    // Show all players' last scores
    for (var entry in playerScores.values) {
      print('Player: ${entry.name},Score:${entry.score}');
    }
    print('');
  }
}
