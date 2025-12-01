import 'package:flutter/material.dart';
import '../../model/quiz.dart';
import '../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  final int finalScore;
  final List<QuestionAnswer> userAnswers;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.finalScore,
    required this.userAnswers,
    required this.onRestart,
  });

  Color _getPerformanceColor() {
    final percentage = (finalScore / userAnswers.length) * 100;
    if (percentage >= 80) return Colors.green;
    if (percentage >= 60) return Colors.orange;
    return Colors.red;
  }

  IconData _getPerformanceIcon() {
    final percentage = (finalScore / userAnswers.length) * 100;
    if (percentage >= 80) return Icons.emoji_events;
    if (percentage >= 60) return Icons.thumb_up;
    return Icons.info;
  }

  String _getPerformanceLevel() {
    final percentage = (finalScore / userAnswers.length) * 100;
    if (percentage >= 80) return 'Excellent';
    if (percentage >= 60) return 'Good';
    if (percentage >= 40) return 'Fair';
    return 'Needs Improvement';
  }

  @override
  Widget build(BuildContext context) {
    final totalQuestions = userAnswers.length;
    final percentage = (finalScore / totalQuestions) * 100;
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
                  _getPerformanceLevel(),
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                // Percentage
                Text(
                  '${percentage.toStringAsFixed(1)}%',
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
                        value: '$finalScore/$totalQuestions',
                      ),
                      const SizedBox(height: 16),
                      _buildResultRow(
                        icon: Icons.cancel,
                        iconColor: Colors.red,
                        label: 'Wrong Answers',
                        value: '${totalQuestions - finalScore}/$totalQuestions',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                // Detailed Results
                if (userAnswers.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Review Your Answers',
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
                // Action Button
                AppButton(
                  'Try Again',
                  onTap: () {
                    onRestart();
                  },
                  icon: Icons.refresh,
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
    return userAnswers.asMap().entries.map((entry) {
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
