class Order {
  final int id;
  final String status;
  final String? paymentUrl;

  Order({required this.id, required this.status, this.paymentUrl});

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json["order_id"] as int,
        status: json["status"] as String,
        paymentUrl: json["payment_url"] as String?,
      );

  Map<String, dynamic> toJson() =>
      {"order_id": id, "status": status, "payment_url": paymentUrl};
}
