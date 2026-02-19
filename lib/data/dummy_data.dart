
import 'package:flutter/material.dart';
import '../models/product.dart';
import '../models/category.dart';
import '../services/api_service.dart';

// قائمة الفئات
List<Category> categories = [];


List<Product> products = [];


Future<void> loadDataFromApi() async {
  try {

    categories = await ApiService.fetchCategories();


    products = await ApiService.fetchProducts();

    print('تم تحميل ${categories.length} فئة و ${products.length} منتج من API.');
  } catch (e) {
    print('خطأ عند جلب البيانات من API: $e');
  }
}
