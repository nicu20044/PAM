/// Exceptii aruncate de stratul Data (data source).
class ServerException implements Exception {
  final int statusCode;
  const ServerException(this.statusCode);
}

class NetworkException implements Exception {
  final String message;
  const NetworkException(this.message);
}

class ParsingException implements Exception {
  final String message;
  const ParsingException(this.message);
}