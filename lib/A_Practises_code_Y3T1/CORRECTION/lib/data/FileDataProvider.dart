import 'dart:io';
import '../domain/quiz.dart';

class FileDataProvider {
  // Path to the ASCII file containing questions
  static const String filePath = "lib/data/questions.txt";

  static List<Question> getQuestions() {
    List<Question> result = [];

    try {
      // Read all lines from the file
      List<String> lines = File(filePath).readAsLinesSync();

      for (var line in lines) {
        // Skip empty lines
        if (line.trim().isEmpty) continue;

        // Split line by '|'
        var parts = line.split('|');
        if (parts.length != 3) {
          print('Invalid line format: $line');
          continue;
        }

        String title = parts[0].trim();
        List<String> choices = parts[1].trim().split(",");
        String goodChoice = parts[2].trim();

        result.add(Question(title: title, choices: choices, goodChoice: goodChoice));
      }
    } catch (e) {
      print('Error reading file: $e');
    }

    return result;
  }
}