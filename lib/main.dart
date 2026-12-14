// A01 requires MaterialApp using only the Flutter SDK.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'services/product_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final products = loadProducts();
  runApp(
    MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Mini Katalog')),
        body: Center(
          child: FutureBuilder(
            future: products,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Text('Ürünler yüklenemedi.');
              }
              final items = snapshot.data;
              return Text(
                items == null
                    ? 'Yükleniyor…'
                    : '${items.length} ürün yüklendi.',
              );
            },
          ),
        ),
      ),
    ),
  );
}
