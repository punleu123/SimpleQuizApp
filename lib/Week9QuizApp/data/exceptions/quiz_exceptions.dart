/// Exception handling for quiz app
class QuizException implements Exception {
  final String message;
  final String? code;
  final Exception? originalException;

  QuizException({required this.message, this.code, this.originalException});

  @override
  String toString() => 'QuizException: $message';
}

class NetworkException extends QuizException {
  NetworkException({required String message})
    : super(message: message, code: 'NETWORK_ERROR');
}

class CacheException extends QuizException {
  CacheException({required String message})
    : super(message: message, code: 'CACHE_ERROR');
}

class DataException extends QuizException {
  DataException({required String message})
    : super(message: message, code: 'DATA_ERROR');
}

class NotFoundException extends QuizException {
  NotFoundException({required String message})
    : super(message: message, code: 'NOT_FOUND');
}
