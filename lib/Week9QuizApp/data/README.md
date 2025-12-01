# Week9 Quiz App - Data Layer

## Folder Structure

```
data/
├── repositories/
│   ├── quiz_repository.dart        # Abstract base class
│   ├── quiz_mock.dart              # Mock data repository (10 questions)
│   ├── quiz_json.dart              # JSON file repository
│   └── result_repository.dart      # Results management
├── datasources/
│   ├── local_quiz_datasource.dart  # Local data source
│   └── remote_quiz_datasource.dart # Remote API data source
├── exceptions/
│   └── quiz_exceptions.dart        # Custom exceptions
└── constants/
    └── quiz_constants.dart         # App constants
```

## Repositories

### QuizMockRepository
- Contains 10 pre-loaded quiz questions
- Fast response time (500ms simulation)
- Good for development and testing

**Methods:**
- `getQuizzes()` - Get all quizzes
- `getQuizById(id)` - Get specific quiz
- `getQuizzesByCount(count)` - Get limited quizzes

### QuizJsonRepository
- Loads quizzes from `assets/data/quizzes.json`
- Can be extended for real API calls
- Handles JSON parsing with error handling

**Methods:**
- `getQuizzes()` - Load from JSON
- `getQuizById(id)` - Find quiz in JSON
- `getQuizzesByCount(count)` - Get limited quizzes

### ResultRepository
- Manages quiz results (save, retrieve, delete)
- Ready for SQLite/Hive database integration
- Can be extended for API calls

**Methods:**
- `saveResult(result)` - Save quiz result
- `getAllResults()` - Retrieve all results
- `getResultById(id)` - Get specific result
- `deleteResult(id)` - Delete result
- `clearAllResults()` - Clear all results

## Data Sources

### QuizLocalDataSource
- Direct local data access
- Fast operations
- Perfect for offline mode

### QuizRemoteDataSource
- Simulates API calls
- Network delay simulation (1s)
- Ready to integrate real API endpoints

## Constants

### QuizConstants
- Quiz settings (total questions, time limit)
- Scoring thresholds
- Animation durations
- Storage keys
- API configuration

### QuizMessages
- User-friendly messages
- Performance level labels
- Error messages

## Exception Handling

Custom exception classes for better error handling:
- `QuizException` - Base exception
- `NetworkException` - Network errors
- `CacheException` - Cache/storage errors
- `DataException` - Data processing errors
- `NotFoundException` - Resource not found

## Usage Example

```dart
// Using Mock Repository
final repository = QuizMockRepository();
final quizzes = await repository.getQuizzes();

// Using JSON Repository
final jsonRepository = QuizJsonRepository();
final quizzes = await jsonRepository.getQuizzes();

// Using Result Repository
final resultRepository = ResultRepository();
await resultRepository.saveResult(quizResult);
```

## How to Add More Quizzes

### Option 1: Add to Mock Repository
Edit `quiz_mock.dart` and add more Quiz objects to `_quizzes` list.

### Option 2: Add to JSON File
Edit `assets/data/quizzes.json` and add more quiz objects:

```json
{
  "id": "11",
  "question": "Your question?",
  "options": ["Option 1", "Option 2", "Option 3", "Option 4"],
  "correctAnswerIndex": 0,
  "explanation": "Explanation here"
}
```

## Integration with Real API

To use a real API instead of mock data:

1. Install `http` package in pubspec.yaml
2. Update `QuizRemoteDataSource` with actual API calls
3. Create a wrapper repository that switches between local/remote based on conditions
