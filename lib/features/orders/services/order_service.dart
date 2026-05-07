// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../features/dashboard/models/order_model.dart';

// class OrderService {
//   static final _collection = FirebaseFirestore.instance.collection('orders');

//   // 🔥 GET
//   static Future<List<OrderModel>> getOrders() async {
//     final snapshot = await _collection.orderBy('date', descending: true).get();

//     return snapshot.docs
//         .map((e) => OrderModel.fromMap(e.data(), e.id))
//         .toList();
//   }

//   // 🔥 ADD
//   static Future<void> addOrder(OrderModel order) async {
//     await _collection.add(order.toMap());
//   }

//   // 🔥 UPDATE STATUS
//   static Future<void> updateStatus(String id, String status) async {
//     await _collection.doc(id).update({'status': status});
//   }

//   // 🔥 UPDATE FULL
//   static Future<void> updateOrder(String id, OrderModel order) async {
//     await _collection.doc(id).update(order.toMap());
//   }

//   // 🔥 DELETE
//   static Future<void> deleteOrder(String id) async {
//     await _collection.doc(id).delete();
//   }
// }