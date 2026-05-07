import 'package:enayah_project/features/cart/models/cart_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class CartService {
  static Database? _database;

  // تهيئة قاعدة البيانات
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'cart.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          "CREATE TABLE cart(id TEXT PRIMARY KEY, name TEXT, imageUrl TEXT, quantity INTEGER, total_price INTEGER)",
        );
      },
    );
  }

  // إضافة منتج للسلة
  Future<void> addToCart(CartModel item) async {
  final db = await database;

  // 1. البحث عن المنتج في السلة
  final List<Map<String, dynamic>> existingItems = await db.query(
    'cart',
    where: 'id = ?',
    whereArgs: [item.id],
  );

  if (existingItems.isNotEmpty) {
    // 2. إذا وجدناه، نحدث الكمية فقط
    // نأخذ الكمية الموجودة في قاعدة البيانات ونضيف عليها كمية الإضافة الجديدة
    int currentQuantity = existingItems.first['quantity'];
    await db.update(
      'cart',
      {'quantity': currentQuantity + item.quantity},
      where: 'id = ?',
      whereArgs: [item.id],
    );
  } else {
    // 3. إذا لم نجده، نضيفه كمنتج جديد تماماً
    await db.insert('cart', item.toJson());
  }
}

  // حذف منتج من السلة
  Future<void> removeFromCart(String id) async {
    final db = await database;
    await db.delete('cart', where: 'id = ?', whereArgs: [id]);
  }

  // عرض محتويات السلة
  Future<List<CartModel>> getCartItems() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('cart');
    return List.generate(maps.length, (i) => CartModel.fromJson(maps[i]));
  }
}
