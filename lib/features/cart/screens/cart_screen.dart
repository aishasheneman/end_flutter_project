import 'package:enayah_project/features/cart/models/cart_model.dart';
import 'package:enayah_project/features/cart/models/order_model.dart';
import 'package:enayah_project/features/cart/services/cart_service.dart';
import 'package:enayah_project/features/cart/services/order_service.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // دالة لجلب البيانات وتحديث الواجهة
  Future<List<CartModel>> _fetchCartItems() async {
    return await CartService().getCartItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("سلة المشتريات")),
      body: FutureBuilder<List<CartModel>>(
        future: _fetchCartItems(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("خطأ: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("السلة فارغة"));
          }

          final cartItems = snapshot.data!;

          return Column(
            children: [
              ListView.builder(
                itemCount: cartItems.length,
                itemBuilder: (context, index) {
                  final item = cartItems[index];
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      leading: Image.network(item.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
                      title: Text(item.name),
                      subtitle: Text("الكمية: ${item.quantity} | الإجمالي: ${item.totalPrice * item.quantity}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () async {
                          // تنفيذ الحذف
                          await CartService().removeFromCart(item.id!);
                          // تحديث الواجهة بعد الحذف
                          setState(() {});
                        },
                      ),
                    ),
                  );
                },
              ),
              ElevatedButton(
  onPressed: () async {
    // داخل صفحة السلة (الجمع التراكمي للأسعار الجاهزة)
final double totalAmount = cartItems.fold(0, (sum, item) => sum + item.totalPrice);
    // 1. إنشاء كائن الطلب (بافتراض لديك قائمة items من السلة)
    final newOrder = OrderModel(
      orderId: "", // سيتم توليده تلقائياً في Firebase
      userId: "current_user_id", 
      items: cartItems, 
      totalPrice: totalAmount, 
      timestamp: DateTime.now(),
    );

    try {
      // 2. استدعاء الخدمة
      await OrderService().placeOrder(newOrder);
      
      // 3. رسالة نجاح
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("تم إرسال طلبك بنجاح!")),
      );
      
      // 4. الانتقال أو تحديث الواجهة
      Navigator.pop(context); 
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("خطأ: ${e.toString()}")),
      );
    }
  },
  child: const Text("تأكيد الطلب"),
)
            ],
          );
        },
      ),
    );
  }
}