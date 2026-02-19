
import '../models/category.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class CategoryRepository {
  static Future<List<Category>> getCategories() async {
    try {
      final response = await ApiService.get('categories');

       if (response['data'] is List) {
        return (response['data'] as List)
            .map((category) => Category.fromJson(category))
            .toList();
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      throw Exception('Failed to load categories: $e');
    }
  }

  static Future<List<Product>> getProductsByCategory(String categoryId) async {
    try {
      final response = await ApiService.get('categories/$categoryId/products');

      if (response['data'] is List) {
        return (response['data'] as List)
            .map((product) => Product.fromJson(product))
            .toList();
      } else {
        throw Exception('Invalid response format');
      }
    } catch (e) {
      throw Exception('Failed to load products by category: $e');
    }
  }

}