class PlaceOrderResult {
  final bool success;
  final bool exists;
  final String? orderId;
  final String? customerId;
  final String? token;

  PlaceOrderResult({
    required this.success,
    required this.exists,
    this.orderId,
    this.customerId,
    this.token,
  });

  factory PlaceOrderResult.fromJson(Map<String, dynamic> json) => PlaceOrderResult(
        success: json['success'] == true,
        exists: json['exists'] == true,
        orderId: json['orderId']?.toString(),
        customerId: json['customerId']?.toString(),
        token: json['token']?.toString(),
      );
}
