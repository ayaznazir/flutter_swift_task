class InvalidResponseException implements Exception {
  final String message;
  InvalidResponseException(this.message);
  
  @override
  String toString() => 'InvalidResponseException: $message';
}
