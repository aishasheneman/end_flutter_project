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