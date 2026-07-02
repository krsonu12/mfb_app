class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'No internet connection.']);
}

class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server error.']);
}

class TimeoutException implements Exception {
  final String message;
  const TimeoutException([this.message = 'Request timed out.']);
}

class UnauthorizedException implements Exception {
  final String message;
  const UnauthorizedException([this.message = 'Unauthorized.']);
}

class ParseException implements Exception {
  final String message;
  const ParseException([this.message = 'Parse error.']);
}
