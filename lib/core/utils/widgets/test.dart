import 'package:enayah_project/core/utils/widgets/cat_filter.dart';
import 'package:enayah_project/core/utils/widgets/custom_header.dart';
import 'package:enayah_project/core/utils/widgets/v_product_card.dart';
import 'package:enayah_project/features/products/models/product_model.dart';
import 'package:enayah_project/features/products/services/product_local_service.dart';
import 'package:enayah_project/features/products/services/product_remote_service.dart';
import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final ProductService productService = ProductService();
  String currentCategory = "الكل";
  List<ProductModel> products = [];

  @override
  void initState() {
    super.initState();
    ProductLocalService().cacheProducts(products);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // لا تستخدم SingleChildScrollView هنا
      body: Column(
        // الـ Column هنا سيأخذ كامل مساحة الشاشة
        children: [
          CustomHeader(), // هذا الجزء يأخذ ارتفاعه الخاص
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Categories",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                CategorySelector(
                  onCategorySelected: (selected) {
                    setState(() {
                      currentCategory = selected;
                    });
                  },
                ),
              ],
            ),
          ),

          // هنا السر: الـ Expanded يخبر الـ Column:
          // "خذ كل المساحة المتبقية تحت الهيدر والكاتيجوري وضع فيها الجريد"
          Expanded(
            child: StreamBuilder<List<ProductModel>>(
              stream: currentCategory == "الكل"
                  ? productService.getAllDataStream()
                  : productService.getFilteredDataStream(currentCategory),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('حدث خطأ: ${snapshot.error}'));
                }

                // التأكد من وجود بيانات
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('لا توجد منتجات حالياً'));
                }

                products = snapshot.data!;
                
                return RefreshIndicator(
                  onRefresh: () async {
                    await ProductLocalService().cacheProducts(products);
                  },
                  child: GridView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ), // موازنة مع البادينج العلوي
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      print("product id : ${products[index].id}");
                      return VProductCard(product: products[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
