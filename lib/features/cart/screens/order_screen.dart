import 'package:enayah_project/features/cart/models/order_model.dart';
import 'package:enayah_project/features/cart/services/order_service.dart';
import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("طلباتي")),
      body: StreamBuilder<List<OrderModel>>(
        stream: OrderService().getUserOrders("user_id_here"),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final order = snapshot.data![index];
              return Card(
                child: ListTile(
                  title: Text("طلب رقم: ${order.orderId}"),
                  subtitle: Text("الإجمالي: ${order.totalPrice} | الحالة: ${order.status}"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              );
            },
          );
        },
      ),
    );
  }
}