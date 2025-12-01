 
import 'data/FileDataProvider.dart';
import 'domain/quiz.dart';
import 'ui/quizConsole.dart';

void main() {

  List<Question> questions = FileDataProvider.getQuestions();

  Quiz quiz = Quiz(questions: questions);
  QuizConsole console = QuizConsole(quiz: quiz);

  console.startQuiz();
}
