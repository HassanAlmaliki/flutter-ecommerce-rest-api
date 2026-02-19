import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import '../models/category.dart';

class ApiService {
  static const String baseUrl = '';

  // دالة GET عامة
  static Future<dynamic> get(String endpoint) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/$endpoint'));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to API: $e');
    }
  }

  // دالة POST عامة
  static Future<dynamic> post(String endpoint, dynamic data) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/$endpoint'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(data),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to post data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to connect to API: $e');
    }
  }

  static Future<List<Category>> fetchCategories() async {
    final jsonData = await get('categories'); // endpoint الفئات
    if (jsonData['data'] != null) {
      List categoriesJson = jsonData['data'];
      return categoriesJson.map((json) => Category.fromJson(json)).toList();
    }
    return [];
  }

  static Future<List<Product>> fetchProducts() async {
    final jsonData = await get('products');
    if (jsonData['data'] != null) {
      List productsJson = jsonData['data'];
      return productsJson.map((json) => Product.fromJson(json)).toList();
    }
    return [];
  }
}
