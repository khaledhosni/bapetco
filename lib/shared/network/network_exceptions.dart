/// Provides a simple set of network exception types that can be used to classify errors.
class NetworkException implements Exception {
  final String message;

  NetworkException([this.message = 'An unexpected network error occurred.']);

  @override
  String toString() => message;
}

/// Wraps an HTTP error with status code and message.
class HttpException extends NetworkException {
  /// Creates an exception with the given HTTP status code and message.
  HttpException({required this.statusCode, String? message})
      : super(message ?? 'An HTTP error occurred.');

  /// The HTTP status code returned by the server.
  final int statusCode;
}