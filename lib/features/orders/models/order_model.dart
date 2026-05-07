// import 'package:cloud_firestore/cloud_firestore.dart';

// class OrderItem {
//   final String productId;
//   final String productName;
//   final String category;
//   final double price;
//   final int quantity;

//   OrderItem({
//     required this.productId,
//     required this.productName,
//     required this.category,
//     required this.price,
//     required this.quantity,
//   });

//   factory OrderItem.fromMap(Map<String, dynamic> map) {
//     return OrderItem(
//       productId: map['productId'] ?? '',
//       productName: map['productName'] ?? '',
//       category: map['category'] ?? '',
//       price: (map['price'] ?? 0).toDouble(),
//       quantity: map['quantity'] ?? 0,
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return {
//       'productId': productId,
//       'productName': productName,
//       'category': category,
//       'price': price,
//       'quantity': quantity,
//     };
//   }
// }

// class OrderModel {
//   final String id;
//   final String customer;
//   final DateTime date;
//   final List<OrderItem> items;
//   final double total;
//   final String status;

//   OrderModel({
//     required this.id,
//     required this.customer,
//     required this.date,
//     required this.items,
//     required this.total,
//     required this.status,
//   });

//   /// 🔥 عدد المنتجات (كل الكمية)
//   int get totalItems =>
//       items.fold(0, (sum, item) => sum + item.quantity);

//   /// 🔥 عدد الأنواع
//   int get uniqueItems => items.length;

//   factory OrderModel.fromMap(Map<String, dynamic> data, String id) {
//     var list = data['items'] as List? ?? [];

//     return OrderModel(
//       id: id,
//       customer: data['customer'] ?? '',
//       date: (data['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
//       items: list
//           .map((i) => OrderItem.fromMap(Map<String, dynamic>.from(i)))
//           .toList(),
//       total: (data['total'] ?? 0).toDouble(),
//       status: data['status'] ?? 'Pending',
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return {
//       'customer': customer,
//       'date': date,
//       'items': items.map((i) => i.toMap()).toList(),
//       'total': total,
//       'status': status,
//     };
//   }
// }