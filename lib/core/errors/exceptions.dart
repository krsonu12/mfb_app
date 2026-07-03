class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'No internet connection.']);

  @override
  String toString() => message;
}

class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server error.']);

  @override
  String toString() => message;
}

class TimeoutException implements Exception {
  final String message;
  const TimeoutException([this.message = 'Request timed out.']);

  @override
  String toString() => message;
}

class UnauthorizedException implements Exception {
  final String message;
  const UnauthorizedException([this.message = 'Unauthorized.']);

  @override
  String toString() => message;
}

class ParseException implements Exception {
  final String message;
  const ParseException([this.message = 'Parse error.']);

  @override
  String toString() => message;
}
