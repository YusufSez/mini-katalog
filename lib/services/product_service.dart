import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

class ProductService {
  static const String assetPath = 'assets/data/products.json';

  Future<List<Product>> loadProducts() async {
    final raw = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['data'] as List<dynamic>? ?? [];

    return list
        .whereType<Map<String, dynamic>>()
        .map(Product.fromJson)
        .toList();
  }

  List<Product> filterProducts({
    required List<Product> products,
    String query = '',
    String category = 'Tümü',
  }) {
    final normalized = query.trim().toLowerCase();

    return products.where((product) {
      final matchesCategory =
          category == 'Tümü' || product.category == category;
      final matchesQuery = normalized.isEmpty ||
          product.name.toLowerCase().contains(normalized) ||
          product.tagline.toLowerCase().contains(normalized) ||
          product.description.toLowerCase().contains(normalized);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  List<String> categoriesFrom(List<Product> products) {
    final categories = products.map((p) => p.category).toSet().toList()
      ..sort();
    return ['Tümü', ...categories];
  }
}
