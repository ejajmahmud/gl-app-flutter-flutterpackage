class PaymentStatus {
  final String error;
  final String message;
  final double amount;
  final String currency;
  final String paid_at;
  // Constructor
  PaymentStatus({
    required this.error,
    required this.message,
    required this.amount,
    required this.currency,
    required this.paid_at,
  });
  // Factory constructor to create an ErrorResponse instance from a Map
  factory PaymentStatus.fromMap(Map<String, dynamic> map) {
    return PaymentStatus(
        message: map['message'] ??
            '', // Defaulting to an empty string if 'message' is null
        error: map['error'] ??
            '', // Defaulting to an empty string if 'provider' is null
        amount: map['amount'] ?? '',
        currency: map['currency'] ?? '',
        paid_at: map['paid_at'] ?? '');
  }

  // Method to convert the ErrorResponse object back into a Map<String, dynamic>
  Map<String, dynamic> toMap() {
    return {
      'message': message,
      'amount': amount,
      'error': error,
      'currency': currency,
      'paid_at': paid_at
    };
  }
}
