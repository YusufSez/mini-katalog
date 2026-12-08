import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/services/product_service.dart';

void main() {
  group('Product model', () {
    test('fromJson / toJson round-trip', () {
      final json = {
        'id': 1,
        'name': 'iPhone 15 Pro',
        'tagline': 'Titanium',
        'description': 'Pro phone',
        'price': '\$999',
        'currency': 'USD',
        'image': 'https://example.com/iphone.png',
        'specs': {'chip': 'A17 Pro', 'camera': '48MP'},
      };

      final product = Product.fromJson(json);
      expect(product.id, 1);
      expect(product.name, 'iPhone 15 Pro');
      expect(product.priceValue, 999);
      expect(product.category, 'iPhone');
      expect(product.specs['chip'], 'A17 Pro');

      final encoded = product.toJson();
      expect(encoded['name'], 'iPhone 15 Pro');
      expect(encoded['specs']['chip'], 'A17 Pro');
    });
  });

  group('ProductService filter', () {
    final service = ProductService();
    final products = [
      Product.fromJson({
        'id': 1,
        'name': 'iPhone 15',
        'tagline': 'Newphoria',
        'description': 'Phone',
        'price': '\$799',
        'currency': 'USD',
        'image': '',
        'specs': {},
      }),
      Product.fromJson({
        'id': 2,
        'name': 'MacBook Air 13"',
        'tagline': 'Light',
        'description': 'Laptop',
        'price': '\$1,099',
        'currency': 'USD',
        'image': '',
        'specs': {},
      }),
    ];

    test('filters by query', () {
      final result = service.filterProducts(
        products: products,
        query: 'macbook',
      );
      expect(result.length, 1);
      expect(result.first.name.contains('MacBook'), isTrue);
    });

    test('filters by category', () {
      final result = service.filterProducts(
        products: products,
        category: 'iPhone',
      );
      expect(result.length, 1);
      expect(result.first.category, 'iPhone');
    });
  });
}
