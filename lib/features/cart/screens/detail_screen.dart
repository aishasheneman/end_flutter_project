import 'package:enayah_project/core/utils/widgets/custom_header.dart';
import 'package:enayah_project/features/cart/models/cart_model.dart';
import 'package:enayah_project/features/cart/services/cart_service.dart';
import 'package:enayah_project/features/products/models/product_model.dart';
import 'package:flutter/material.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.productItems});
  final ProductModel productItems;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int quantity = 1;
  int get totalPrice => quantity * widget.productItems.price;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            CustomHeader(),

            // 1. صورة المنتج (تأخذ جزءاً مناسباً من الشاشة)
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Center(
                  child: Image.network(widget.productItems.imageUrl),
                ), // استبدلها بـ Image.network
              ),
            ),

            // 2. تفاصيل المنتج
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.productItems.name,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      widget.productItems.description,
                      style: TextStyle(color: Colors.grey),
                    ),
                    Spacer(),
                    Text(
                      "السعر: ${widget.productItems.price} ر.س",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("الكمية:"),
                        DropdownButton<int>(
                          value: quantity,
                          items: List.generate(5, (index) => index + 1)
                              .map(
                                (int val) => DropdownMenuItem(
                                  value: val,
                                  child: Text("$val"),
                                ),
                              )
                              .toList(),
                          onChanged: (val) => setState(() => quantity = val!),
                        ),
                      ],
                    ),

                    Text(
                      "السعر الإجمالي: ${totalPrice.toString()} ر.س",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    Spacer(),

                    // 3. زر الإضافة (ثابت في الأسفل)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        // في كود الزر:
                        onPressed: () async {
                          print("product id: ${widget.productItems.id}");
                          CartModel newItem = CartModel(
                            id: widget.productItems.id, // من بيانات المنتج الحالي
                            name: widget.productItems.name,
                            imageUrl: widget.productItems.imageUrl,
                            quantity:quantity,
                            totalPrice: totalPrice, // المتغير التفاعلي الذي عرفناه سابقاً
                          );

                          await CartService().addToCart(newItem);

                          // رسالة تأكيد للمستخدم
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("تمت الإضافة للسلة بنجاح")),
                          );
                        },
                        child: Text("أضف إلى السلة"),
                      ),
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
