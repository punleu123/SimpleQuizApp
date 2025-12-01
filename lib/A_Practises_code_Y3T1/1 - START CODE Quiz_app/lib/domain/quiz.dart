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

  bool isGood() {
    return answerChoice == question.goodChoice;
  }

  int getPointsEarned() {
    return isGood() ? question.points : 0;
  }
}

class Quiz {
  List<Question> questions;
  List<Answer> answers = [];

  Quiz({required this.questions});

  void addAnswer(Answer answer) {
    answers.add(answer);
  }

  int getScoreInPoints() {
    int totalPoints = 0;
    for (var answer in answers) {
      totalPoints += answer.getPointsEarned();
    }
    return totalPoints;
  }

  int getTotalPossiblePoints() {
    int total = 0;
    for (var q in questions) {
      total += q.points;
    }
    return total;
  }

  int getScoreInPercentage() {
    if (answers.isEmpty) return 0;
    return ((getScoreInPoints() / getTotalPossiblePoints()) * 100).toInt();
  }
}
