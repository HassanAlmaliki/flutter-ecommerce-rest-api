// في ملف core/models/cart_item.dart
import 'package:ecommerce/data/dummy_data.dart';

import 'product.dart';

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get subtotal => product.price * quantity;
}

// بيانات سلة وهمية
// final List<CartItem> dummyCartItems = [
//   CartItem(product: Product.firstWhere((p) => p.id == 'p1')), // ساعة ذكية
//    CartItem(product: dummyProducts.firstWhere((p) => p.id == 'p4'), quantity: 2), // سماعات
// ];