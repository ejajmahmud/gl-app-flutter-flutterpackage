class PaymentRequest {
  // The [amount] payment amount.
  ///
  /// The value decimal
  final double amount;
  // The [orderId] orer number from client.
  ///
  /// The value int
  final int orderId;
  // The [currency] payment currency.
  ///
  /// The value string, khr or usd.
  final String currency;

  PaymentRequest(
      {required this.amount, required this.orderId, required this.currency});

  // Convert a User instance to a JSON object
  Map<String, dynamic> toJson() {
    return {'amount': amount, 'orderId': orderId, 'currency': currency};
  }

  // Convert a JSON object to a User instance
  factory PaymentRequest.fromJson(Map<String, dynamic> json) {
    return PaymentRequest(
        amount: json['amount'],
        orderId: json['orderId'],
        currency: json['currency']);
  }
}
