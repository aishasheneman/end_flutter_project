class CartModel {
  final String? id;
  final String name;
  final String imageUrl;
  final int quantity;
  final int totalPrice;
  CartModel({
    required this.name,
    this.id,
    required this.imageUrl,
    required this.quantity,
    required this.totalPrice,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      imageUrl: json ['imageUrl']??'', 
      quantity: (json['quantity']) ?? 0,
       totalPrice: (json['total_price']) ?? 0,
    );
  }

  Map <String,dynamic> toJson(){
    return{
      'id' : id,
      'name':name,
      'imageUrl':imageUrl,
      'quantity':quantity,
      'total_price' :totalPrice,

    };
  }
}
