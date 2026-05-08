import 'package:enayah_project/features/cart/models/cart_model.dart';

class OrderModel {
  final String orderId;
  final String userId;
  final List<CartModel> items;
  final double totalPrice;
  final DateTime timestamp;
  final String status;

  OrderModel({
    required this.orderId,
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.timestamp,
    this.status = "قيد الانتظار",
  });

  Map<String, dynamic> toJson() => {
    'orderId': orderId,
    'userId': userId,
    'items': items.map((e) => e.toJson()).toList(),
    'totalPrice': totalPrice,
    'timestamp': timestamp.toIso8601String(),
    'status': status,
  };

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      orderId: json['orderId'] ?? '',

      userId: json['userId'] ?? '',

      items: (json['items'] as List<dynamic>? ?? [])
          .map((e) => CartModel.fromJson(e))
          .toList(),

      totalPrice: (json['totalPrice'] ?? 0).toDouble(),

      timestamp: DateTime.tryParse(
        json['timestamp'] ?? '',
      ) ??
          DateTime.now(),

      status: json['status'] ?? 'قيد الانتظار',
    );
  }
}