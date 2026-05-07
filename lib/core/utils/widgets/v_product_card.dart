import 'package:enayah_project/features/cart/screens/detail_screen.dart';
import 'package:enayah_project/features/products/models/product_model.dart';
import 'package:enayah_project/features/products/services/product_local_service.dart';
import 'package:flutter/material.dart';

class VProductCard extends StatefulWidget {
  final ProductModel product;

  VProductCard({super.key, required this.product});

  @override
  State<VProductCard> createState() => _VProductCardState();
}

class _VProductCardState extends State<VProductCard> {
  final ProductLocalService productLocalService = ProductLocalService();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // القسم العلوي: الصورة وزر المفضلة
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.network(
                  widget.product.imageUrl,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 5,
                top: 5,
                child: CircleAvatar(
                  backgroundColor: Colors.white.withOpacity(0.8),
                  child: IconButton(
                    icon: Icon(
                      widget.product.islike == 1
                          ? Icons.favorite
                          : Icons.favorite_border,
                      color: widget.product.islike == 1
                          ? Colors.red
                          : Colors.grey,
                    ),
                    onPressed: () async {
                      int newStatus = widget.product.islike == 1 ? 0 : 1;

                      // 2. التحديث في قاعدة البيانات المحلية
                      await productLocalService.updateLikeStatus(
                        widget.product.id!,
                        newStatus == 1,
                      );

                      // 3. التحديث في الواجهة
                      setState(() {
                        widget.product.islike = newStatus;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),

          // القسم السفلي: الاسم، السعر، وزر الإضافة
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${widget.product.price.toString()} ر.س",
                        style: const TextStyle(
                          color: Color(0xFFE67D5E),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          print("project id : ${widget.product.id}");
                          Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => DetailScreen(productItems: widget.product),
        ),
      );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: const Color(0xFF2D5572),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
