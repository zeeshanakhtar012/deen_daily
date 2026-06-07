class ServerException implements Exception {
  final String message;
  final int? code;
  const ServerException(this.message, {this.code});
}

class CacheException implements Exception {
  final String message;
  final int? code;
  const CacheException(this.message, {this.code});
}

class AuthException implements Exception {
  final String message;
  final int? code;
  const AuthException(this.message, {this.code});
}

class NetworkException implements Exception {
  final String message;
  final int? code;
  const NetworkException(this.message, {this.code});

  @override
  String toString() => 'NetworkException: $message (code: $code)';
}
