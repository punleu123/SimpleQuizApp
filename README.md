# Flutter & Dart Learning Course 📚

A comprehensive Flutter and Dart learning project showcasing various concepts, widgets, and patterns learned throughout the course. This repository contains multiple practice projects and exercises for **Year 3, Term 1 (Y3T1)**.

## 📖 Course Overview

This is an **educational repository** designed for learning Dart and Flutter development. It contains:
- Fundamental Dart programming concepts
- Flutter widget interactions
- State management patterns
- UI/UX design principles
- Data handling and repositories
- Best practices in mobile development

## 📁 Project Structure

```
fultter_projects/
├── lib/
│   ├── Week9QuizApp/          ⭐ Main Project - Complete Quiz Application
│   ├── Week7/                  📍 Season Card App
│   ├── Week8PracticeForm/      📋 Form Practice
│   ├── ExpanseApp/             💰 Expense Tracker
│   ├── W8-S2/                  🌡️ Temperature Converter
│   ├── Week5/                  🎯 Basic Exercises
│   └── Activities/             📝 Various Activities
├── assets/                     🖼️ Images and Data Files
├── android/                    🤖 Android Native Code
├── ios/                        🍎 iOS Native Code
└── pubspec.yaml               📦 Project Dependencies
```

## 🎯 Main Project: Week9 Quiz App

The flagship project of this course - a fully functional **Quiz Application** built with Flutter.

### Features:
- ✅ **Welcome Screen** - Beautiful introduction screen
- ✅ **Quiz Screen** - Interactive multiple-choice questions
- ✅ **Results Screen** - Score display and detailed review
- ✅ **State Management** - Proper StatefulWidget usage
- ✅ **Professional UI** - Gradient backgrounds, smooth animations
- ✅ **Data Layer** - Repository pattern for data access
- ✅ **Mock & JSON Data** - Flexible data sources
- ✅ **Error Handling** - Comprehensive exception handling

### Project Structure:
```
lib/Week9QuizApp/
├── main.dart                  # Entry point
├── model/quiz.dart            # Data models
├── ui/
│   ├── quiz_app.dart          # Main app state manager
│   ├── screens/               # 3 main screens
│   └── widgets/               # Reusable components
└── data/
    ├── repositories/          # Data access layer
    ├── datasources/           # Local & remote data
    ├── exceptions/            # Custom exceptions
    └── constants/             # App constants
```

### Quiz Questions (10 Total):
1. Capital of France → **Paris**
2. Red Planet → **Mars**
3. Largest Ocean → **Pacific Ocean**
4. Romeo & Juliet Author → **William Shakespeare**
5. Chemical Symbol for Gold → **Au**
6. Smallest Country → **Vatican City**
7. Element with Atomic #1 → **Hydrogen**
8. Year Titanic Sank → **1912**
9. Mona Lisa Painter → **Leonardo da Vinci**
10. Speed of Light → **300,000 km/s**

### Performance Levels:
| Score | Level | Status |
|-------|-------|--------|
| ≥ 80% | Excellent | 🏆 |
| ≥ 60% | Good | 👍 |
| ≥ 40% | Fair | ℹ️ |
| < 40% | Needs Improvement | ℹ️ |

## 🎓 Learning Modules

### Week 5-7: Foundations
- Stateless & Stateful Widgets
- Basic Layouts
- Season Card Widget
- Dice Game
- Discount Card
- Layout Exercises

### Week 8: Forms & State Management
- Form Handling
- Text Input Validation
- Temperature Converter
- Expense Tracker
- Profile Display

### Week 9: Advanced Concepts ⭐
- **Quiz App** - Complete application
- Repository Pattern
- Multiple Screen Navigation
- Data Persistence
- Performance Optimization
- Custom Widgets
- Professional UI/UX

## 🚀 Getting Started

### Prerequisites:
```bash
- Flutter SDK (3.0+)
- Dart SDK (3.0+)
- VS Code or Android Studio
- Git
```

### Installation:

1. **Clone the repository:**
```bash
git clone https://github.com/punleu123/SimpleQuizApp.git
cd SimpleQuizApp
```

2. **Install dependencies:**
```bash
flutter pub get
```

3. **Run the Quiz App:**
```bash
flutter run lib/Week9QuizApp/main.dart
```

4. **Or run specific projects:**
```bash
# Temperature Converter
flutter run lib/Week7/Week8/EXERCISE-3/main.dart

# Expense Tracker
flutter run lib/ExpanseApp/main.dart

# Season Card
flutter run lib/Week7/seasonCard.dart
```

## 📚 Key Concepts Covered

### Dart Fundamentals:
- ✅ Variables & Data Types
- ✅ Functions & Methods
- ✅ Classes & Objects (OOP)
- ✅ Lists, Maps, Collections
- ✅ Exception Handling
- ✅ Async/Await

### Flutter Widgets:
- ✅ Stateless & Stateful Widgets
- ✅ Scaffold, AppBar, Drawer
- ✅ Container, Column, Row
- ✅ Text, Button, TextField
- ✅ ListView, GridView
- ✅ Custom Widgets

### Architecture Patterns:
- ✅ Repository Pattern
- ✅ Data Layer Separation
- ✅ State Management
- ✅ Clean Code Principles
- ✅ Error Handling

### UI/UX Design:
- ✅ Gradient Backgrounds
- ✅ Animation & Transitions
- ✅ Responsive Design
- ✅ Color Schemes
- ✅ Typography

## 🔧 Technologies Used

| Technology | Version | Purpose |
|-----------|---------|---------|
| Flutter | 3.0+ | UI Framework |
| Dart | 3.0+ | Programming Language |
| Git | Latest | Version Control |
| VS Code | Latest | Code Editor |

## 📖 How to Navigate This Course

1. **Start with Week 5-7** - Learn fundamentals
2. **Move to Week 8** - Practice state management
3. **Master Week 9** - Complete the Quiz App project
4. **Explore all features** - Understand architecture patterns

## 🎨 Code Highlights

### Model Layer (Quiz):
```dart
class Quiz {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String? explanation;
  
  // Serialization methods
  factory Quiz.fromJson(Map<String, dynamic> json) { ... }
  Map<String, dynamic> toJson() { ... }
}
```

### Repository Pattern:
```dart
// Multiple data sources
class QuizMockRepository { ... }      // 10 questions
class QuizJsonRepository { ... }      // From assets
class QuizRemoteDataSource { ... }    // API ready
```

### State Management:
```dart
class _QuizAppState extends State<QuizApp> {
  int _currentScreen = 0;
  int _finalScore = 0;
  List<QuestionAnswer> _userAnswers = [];
  
  void _startQuiz() { ... }
  void _showResults() { ... }
  void _restartQuiz() { ... }
}
```

## 📊 Progress Tracking

- ✅ Week 5: Basic Dart & Flutter
- ✅ Week 7: Widgets & Layouts
- ✅ Week 8: Forms & State Management
- ✅ Week 9: Complete Quiz Application
- 🔄 Ongoing: Code Refinement & Best Practices

## 🐛 Common Issues & Solutions

### Issue: Assets not found
**Solution:** Update `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/
    - assets/data/
    - assets/images/
```

### Issue: App doesn't start
**Solution:** Run these commands:
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: Hot reload not working
**Solution:** 
```bash
# Stop the app and rebuild
flutter run --no-fast-start
```

## 📚 Learning Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design](https://material.io/design)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)

## 📝 Notes for Learners

- This is a **learning project** - not production code
- Each week builds upon previous weeks
- Comments explain complex logic
- Try to modify and experiment with code
- Check Git history to see progression

## 🎓 Learning Outcomes

After completing this course, you'll understand:
1. ✅ Dart programming fundamentals
2. ✅ Flutter widget system
3. ✅ State management patterns
4. ✅ Professional app architecture
5. ✅ Best practices in mobile development
6. ✅ How to build complete applications
7. ✅ Code organization & scalability
8. ✅ User interface design principles

## 💡 Tips for Success

1. **Read the code carefully** - Understand the logic
2. **Experiment** - Modify and test changes
3. **Follow patterns** - Use repository pattern consistently
4. **Test thoroughly** - Try different scenarios
5. **Comment your code** - Explain complex logic
6. **Ask questions** - Clarify confusing concepts
7. **Practice regularly** - Code daily
8. **Review past weeks** - Reinforce learning

## 📄 License

This is an **educational project** for learning purposes. Feel free to use it as a learning resource.

## 👤 Author

**Punleu** - Y3T1 Flutter & Dart Learning Course

---

## 🚀 Ready to Learn?

1. Clone this repository
2. Explore the code
3. Run the applications
4. Modify and experiment
5. Learn and grow!

**Happy Coding! 🎉**

---

**Last Updated:** December 1, 2025  
**Status:** Active Learning Project


## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
