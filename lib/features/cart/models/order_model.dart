import 'package:enayah_project/features/cart/models/cart_model.dart';

class OrderModel {
  final String orderId;
  final String userId;
  final List<CartModel> items; // قائمة المنتجات من السلة
  final double totalPrice;
  final DateTime timestamp;
  final String status; // حالة الطلب (قيد الانتظار، تم القبول، إلخ)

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
}