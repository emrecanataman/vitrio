import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/product.dart';

Future<List<Product>> loadProducts() async {
  final source = await rootBundle.loadString('assets/data/products.json');
  return parseProducts(source);
}

List<Product> parseProducts(String source) {
  if (jsonDecode(source) case {'status': 'success', 'data': List items}) {
    return [
      for (final item in items)
        if (item is Map<String, dynamic>)
          Product.fromJson(item)
        else
          throw const FormatException('Ürün nesnesi bekleniyor.'),
    ];
  }
  throw const FormatException('Geçersiz katalog.');
}
