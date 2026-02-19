import 'package:ecommerce/models/cart_item.dart';
import 'package:ecommerce/models/product.dart';
import 'package:flutter/foundation.dart';

// مدير السلة يستخدم ChangeNotifier لإبلاغ الواجهات بالتحديث
class CartManager with ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  // حساب الكمية الإجمالية (لعداد الأيقونة)
  int get totalQuantity => _items.fold(0, (sum, item) => sum + item.quantity);

  // حساب المجموع الفرعي
  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.subtotal);

  // نمط Singleton لضمان وجود نسخة واحدة فقط من السلة في التطبيق
  static final CartManager _instance = CartManager._internal();
  factory CartManager() {
    return _instance;
  }
  CartManager._internal();

  // إضافة منتج للسلة
  void addItem(Product product) {
    // التحقق إن كان المنتج موجوداً مسبقاً
    final existingItemIndex = _items.indexWhere((item) => item.product.id == product.id);

    if (existingItemIndex >= 0) {
      _items[existingItemIndex].quantity += 1; // زيادة الكمية
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }
    // إبلاغ جميع المستمعين لإعادة بناء الواجهة
    notifyListeners();
  }

  // تحديث كمية المنتج (من CartScreen)
  void updateQuantity(CartItem item, int delta) {
    final index = _items.indexOf(item);
    if (index >= 0) {
      _items[index].quantity += delta;

      if (_items[index].quantity <= 0) {
        _items.removeAt(index); // حذف إذا وصلت الكمية إلى صفر
      }
      notifyListeners();
    }
  }


  void clearCart() {
    _items.clear();
    notifyListeners(); // إبلاغ الواجهات بأن السلة أصبحت فارغة
  }
}

// إنشاء نسخة عامة يمكن الوصول إليها من أي مكان
final cartManager = CartManager();