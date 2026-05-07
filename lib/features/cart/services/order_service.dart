import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:enayah_project/features/cart/models/order_model.dart';
import 'package:enayah_project/features/cart/services/cart_service.dart';

class OrderService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> placeOrder(OrderModel order) async {
    // 1. رفع الطلب لـ Firebase
    await _db.collection("orders").doc().set(order.toJson());
    
    // 2. تفريغ السلة المحلية بعد نجاح الطلب
    await CartService().removeFromCart(null); 
  }

  // جلب طلبات المستخدم
  Stream<List<OrderModel>> getUserOrders(String userId) {
    return _db.collection("orders")
        .where("userId", isEqualTo: userId)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) => OrderModel.fromJson(doc.data())).toList());
  }
}