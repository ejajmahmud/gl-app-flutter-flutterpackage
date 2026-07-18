class ErrorResponse {
  final String message;
  final String provider;
  final List<String> data;

  // Constructor
  ErrorResponse({
    required this.message,
    required this.provider,
    required this.data,
  });

  // Factory constructor to create an ErrorResponse instance from a Map
  factory ErrorResponse.fromMap(Map<String, dynamic> map) {
    return ErrorResponse(
      message: map['message'] ??
          '', // Defaulting to an empty string if 'message' is null
      provider: map['provider'] ??
          '', // Defaulting to an empty string if 'provider' is null
      data: List<String>.from(
          map['data'] ?? []), // Defaulting to an empty list if 'data' is null
    );
  }

  // Method to convert the ErrorResponse object back into a Map<String, dynamic>
  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'provider': provider,
      'data': data,
    };
  }
}
