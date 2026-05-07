import 'package:enayah_project/features/products/models/product_model.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class ProductLocalService {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'enayah_project_database.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products (
        id TEXT PRIMARY KEY,
        name TEXT,
        catogry TEXT,
        description TEXT,
        created_at DATETIME,
        imageUrl TEXT,
        price INTEGER,
        status Text,
        stock INTEGER,
        islike INTEGER 
      )
    ''');
  }

  // --- 1. دالة حفظ البيانات في الكاش ---
// داخل ProductLocalService
Future<void> cacheProducts(List<ProductModel> products) async {
  final db = await database;
  
  await db.transaction((txn) async {
    for (var product in products) {
      // نستخدم INSERT OR IGNORE أو التحقق للتأكد من عدم مسح حقل islike
      await txn.insert(
        'products',
        {
          'id': product.id,
          'name': product.name,
          'catogry': product.category,
          'description': product.description,
          'imageUrl': product.imageUrl,
          'price': product.price,
          'status': product.status,
          'stock': product.stock,
          'islike': 0, // يتم وضع 0 فقط عند الإضافة لأول مرة
        },
        conflictAlgorithm: ConflictAlgorithm.ignore, // يتجاهل الإضافة إذا كان الـ ID موجوداً
      );
    }
  });
}
  // 2. دالة جلب البيانات من الكاش 
  Future<List<ProductModel>> getCachedPosts(String sql) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.rawQuery(sql);

    if (maps.isEmpty) return [];
    
    return maps.map((json) => ProductModel.fromJson(json)).toList();
  }

  Future<void> updateLikeStatus(String productId, bool isLiked) async {
  final db = await database;
  await db.update(
    'products',
    {'islike': isLiked ? 1 : 0}, // تحويل true/false إلى 1/0
    where: 'id = ?',
    whereArgs: [productId],
  );
  print("تم تحديث حالة المنتج $productId إلى: ${isLiked ? 'مفضل' : 'غير مفضل'}");
}

}