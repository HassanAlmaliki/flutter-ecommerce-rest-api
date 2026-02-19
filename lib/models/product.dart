

import 'package:flutter/material.dart';


class Product {
  final String id;
  final String name;
  final String? imageUrl;
  final String category;
  final double price;
  final String? description;
  final int stock;

  Product({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.price,
    required this.category,
    this.description,
    required this.stock,
  });

  // تحويل JSON إلى كائن Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      price: double.tryParse(json['price']?.toString() ?? '0') ?? 0.0,
      imageUrl: json['image'],
      category: json['slug'],
      description: json['description'],
      stock: (json['stock'] is int) ? json['stock'] : int.tryParse(json['stock']?.toString() ?? '0') ?? 0,
    );
  }

  // تحويل كائن Product إلى JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image': imageUrl,
      'slug':  category,

      'description': description,
      'stock': stock,
    };
  }
}

List<Product> parseProducts(List<dynamic> jsonList) {
  return jsonList.map((json) => Product.fromJson(json)).toList();
}
