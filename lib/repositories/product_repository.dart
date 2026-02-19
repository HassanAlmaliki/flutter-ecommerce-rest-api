
import '../models/product.dart';
import '../services/api_service.dart';

class ProductRepository {
  static Future<List<Product>> getProducts() async {
    try {
      final response = await ApiService.get('products');

      if (response['data'] is List) {
        return (response['data'] as List)
            .map((product) => Product.fromJson(product))
            .toList();
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }



}