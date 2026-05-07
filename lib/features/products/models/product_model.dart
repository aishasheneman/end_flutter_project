class ProductModel {
  final String? id;
  final String name;
  final String category;
  final String description;
  final DateTime? createdAt;
  final String imageUrl;
  final int price;
  final String status;
  final int stock;
   int islike;

  ProductModel({
    required this.name,
    required this.category,
    required this.description,
    this.id,
   this.createdAt,
    required this.imageUrl,
    required this.price,
    required this.status,
    required this.stock,
     this.islike = 0,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      category: json['specialization'] ?? '',
      description: json['description'] ?? '', 
      createdAt: null,
      imageUrl: json ['imageUrl']??'',
      price: (json['price'] as num?)?.toInt() ?? 0,
      status: json['status']??'',
      stock: json['stock']??'',
      islike: (json['islike'] as num?)?.toInt() ?? 0,
    );
  }

  Map <String,dynamic> toJson(){
    return{
      'name':name,
      'description':description,
      'category':category,
      'imageUrl':imageUrl,
      'price':price,
      'status':status,
      'stock':stock,
    };
  }
}
