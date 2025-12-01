import 'package:flutter/material.dart';
import '../widgets/app_button.dart';
import '../../model/quiz.dart';
import 'welcome_screen.dart';

class ResultScreen extends StatelessWidget {
  final QuizResult result;

  const ResultScreen({Key? key, required this.result}) : super(key: key);

  Color _getPerformanceColor() {
    if (result.percentage >= 80) return Colors.green;
    if (result.percentage >= 60) return Colors.orange;
    return Colors.red;
  }

  IconData _getPerformanceIcon() {
    if (result.percentage >= 80) return Icons.emoji_events;
    if (result.percentage >= 60) return Icons.thumb_up;
    return Icons.info;
  }

  @override
  Widget build(BuildContext context) {
    final performanceColor = _getPerformanceColor();
    final performanceIcon = _getPerformanceIcon();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.blue.shade700, Colors.blue.shade400],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 32),

                // Performance Icon
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: performanceColor,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: performanceColor.withOpacity(0.5),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Icon(performanceIcon, size: 50, color: Colors.white),
                ),
                const SizedBox(height: 24),

                // Performance Level
                Text(
                  result.performanceLevel,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),

                // Percentage
                Text(
                  '${result.percentage.toStringAsFixed(1)}%',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                const SizedBox(height: 40),

                // Results Card
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildResultRow(
                        icon: Icons.check_circle,
                        iconColor: Colors.green,
                        label: 'Correct Answers',
                        value:
                            '${result.correctAnswers}/${result.totalQuestions}',
                      ),
                      const SizedBox(height: 16),
                      _buildResultRow(
                        icon: Icons.cancel,
                        iconColor: Colors.red,
                        label: 'Wrong Answers',
                        value:
                            '${result.wrongAnswers}/${result.totalQuestions}',
                      ),
                      const SizedBox(height: 16),
                      _buildResultRow(
                        icon: Icons.help_outline,
                        iconColor: Colors.blue,
                        label: 'Total Questions',
                        value: result.totalQuestions.toString(),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),

                // Detailed Results
                if (result.answers.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Review Answers',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ..._buildDetailedResults(),
                    ],
                  ),
                const SizedBox(height: 40),

                // Action Buttons
                Column(
                  children: [
                    AppButton(
                      label: 'Try Again',
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const WelcomeScreen(),
                          ),
                          (route) => false,
                        );
                      },
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (context) => const WelcomeScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white, width: 2),
                        minimumSize: const Size(double.infinity, 56),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Home',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResultRow({
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 28),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }

  List<Widget> _buildDetailedResults() {
    return result.answers.asMap().entries.map((entry) {
      final index = entry.key;
      final answer = entry.value;
      final isCorrect = answer.isCorrect;

      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color:
              isCorrect
                  ? Colors.green.withOpacity(0.1)
                  : Colors.red.withOpacity(0.1),
          border: Border.all(
            color: isCorrect ? Colors.green : Colors.red,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect ? Colors.green : Colors.red,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Q${index + 1}: ${answer.quiz.question}',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Your answer: ${answer.quiz.options[answer.selectedAnswerIndex]}',
              style: TextStyle(
                fontSize: 13,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            if (!isCorrect) ...[
              const SizedBox(height: 8),
              Text(
                'Correct answer: ${answer.quiz.options[answer.quiz.correctAnswerIndex]}',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.white.withOpacity(0.8),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
            if (answer.quiz.explanation != null) ...[
              const SizedBox(height: 8),
              Text(
                'Explanation: ${answer.quiz.explanation}',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.7),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ],
        ),
      );
    }).toList();
  }
}
