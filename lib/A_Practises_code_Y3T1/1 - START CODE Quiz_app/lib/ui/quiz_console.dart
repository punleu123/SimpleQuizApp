void main() {
  print('--- Welcome to the Quiz ---\n');

  // Simulated answers
  quiz.addAnswer(Answer(question: quiz.questions[0], answerChoice: 'Paris'));
  quiz.addAnswer(Answer(question: quiz.questions[1], answerChoice: '4'));

  // Display
  for (var answer in quiz.answers) {
    print(
      'Question: ${answer.question.title} - (${answer.question.points} points)',
    );
    print('Choices: ${answer.question.choices}');
    print('Your answer: ${answer.answerChoice}\n');
  }

  print('--- Quiz Finished ---');
  print('Your score in percentage: ${quiz.getScoreInPercentage()} %');
  print('Your score in points: ${quiz.getScoreInPoints()}');
}
