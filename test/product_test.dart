import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_catalog/models/product.dart';
import 'package:mini_catalog/services/product_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Yerel katalogdaki tüm alanlar dönüşümde korunur', () async {
    final raw = jsonDecode(
      await rootBundle.loadString('assets/data/products.json'),
    );
    final products = await loadProducts();
    expect(products, isNotEmpty);
    expect(products.length, raw['meta']['count']);
    expect(products.map((p) => p.toJson()).toList(), raw['data']);
    final first = raw['data'].first;
    expect(products.first.name, first['name']);
    expect(products.first.price, first['price']);
    expect(
      () => Product.fromJson({
        ...Map<String, dynamic>.from(first),
        'specs': {'x': 1},
      }),
      throwsFormatException,
    );
  });

  test('Boş liste geçerlidir, bozuk veri reddedilir', () {
    expect(parseProducts('{"status":"success","data":[]}'), isEmpty);
    for (final source in [
      '{',
      '{}',
      '{"status":"success","data":[null]}',
      '{"status":"success","data":[{}]}',
    ]) {
      expect(() => parseProducts(source), throwsFormatException);
    }
  });
}
