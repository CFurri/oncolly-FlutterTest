/// Base class for all exceptions in the application
class AppException implements Exception {
  final String message;
  final int? code;

  const AppException({
    required this.message,
    this.code,
  });

  @override
  String toString() => 'AppException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Exception for server-related errors
class ServerException extends AppException {
  const ServerException({
    required super.message,
    super.code,
  });
}

/// Exception for cache-related errors
class CacheException extends AppException {
  const CacheException({
    required super.message,
    super.code,
  });
}

/// Exception for network-related errors
class NetworkException extends AppException {
  const NetworkException({
    required super.message,
    super.code,
  });
}
