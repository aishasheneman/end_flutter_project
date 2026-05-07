import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:enayah_project/features/products/models/product_model.dart';

class ProductService {
final FirebaseFirestore _db = FirebaseFirestore.instance;

Stream<List<ProductModel>> getAllDataStream() {
  return _db.collection("products").snapshots().map((snapshot) {
    return snapshot.docs.map((doc) {
      // 1. استخراج البيانات
      final data = doc.data();
      // 2. إضافة الـ id الخاص بالوثيقة إلى البيانات
      data['id'] = doc.id; 
      // 3. تحويلها للموديل
      return ProductModel.fromJson(data);
    }).toList();
  });
}

Stream<List<ProductModel>> getFilteredDataStream(String category) {
  return _db
      .collection("products")
      .where("category", isEqualTo: category)
      .snapshots()
      .map((snapshot) {
    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id; // إسناد الـ ID هنا أيضاً
      return ProductModel.fromJson(data);
    }).toList();
  });
}
}