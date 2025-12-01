import '../domain/quiz.dart';

class FakeDataProvider {
  static List<Question> getQuestions() {
    return [
      Question(
          title: "Capital of France?",
          choices: ["Paris", "London", "Rome"],
          goodChoice: "Paris"),
      Question(title: "2 + 2 = ?", choices: ["2", "4", "5"], goodChoice: "4"),
    ];
  }
}
