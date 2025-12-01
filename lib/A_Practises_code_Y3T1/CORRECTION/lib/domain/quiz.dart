class Quiz {
  List<Question> questions;
  List<Answer> answers = [];

  Quiz({required this.questions});

  void addAnswer(Answer answer) {
    answers.add(answer);
  }

  // Return the score within a percentage baed value
  int getScore(){
    int goodAnswers =0;
    for (Answer answer in answers) {
      if (answer.isGoodAnswer()) {
        goodAnswers++;
      }
    }
    // % in integer (0...100)
    return  ((goodAnswers / questions.length) * 100).floor(); 
  }
}

class Question {
  String title;
  List<String> choices;
  String goodChoice;

  Question(
      {required this.title, required this.choices, required this.goodChoice});
}

class Answer {
  Question question;

  String anwerChoice;

  Answer({required this.question, required this.anwerChoice});

  bool isGoodAnswer() {
    return anwerChoice == question.goodChoice;
  }
}
