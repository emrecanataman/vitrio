import 'dart:async';

// Flutter SDK Material (3.50.3).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_catalog/main.dart';
import 'package:mini_catalog/cart.dart';
import 'package:mini_catalog/models/product.dart';
import 'package:mini_catalog/screens/catalog_screen.dart';
import 'package:mini_catalog/screens/product_detail_screen.dart';

Product sample(int id, String name, String price) => Product(
  id: id,
  name: name,
  price: price,
  currency: 'USD',
  image: 'missing-$id.png',
  tagline: 'Sample model',
  description: 'Description $id',
  specs: {'Size': '$id cm'},
);

void main() {
  final products = [
    sample(1, 'Mini', r'$499'),
    sample(2, 'Mini Plus', r'$1,299'),
    sample(3, 'Max', r'$799'),
  ];

  Future<void> show(
    WidgetTester tester,
    List<Product> items, {
    double scale = 1,
  }) async {
    tester.view.physicalSize = const Size(340, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: catalogTheme(),
        home: MediaQuery(
          data: MediaQueryData(
            size: const Size(340, 780),
            textScaler: TextScaler.linear(scale),
          ),
          child: CatalogScreen(products: Future.value(items), cart: Cart()),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('Arama, fiyat, route argümanı ve geri dönüş', (tester) async {
    await show(tester, products);
    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('3 ürün'), findsOneWidget);
    expect(find.byIcon(Icons.image_not_supported_outlined), findsWidgets);
    final field = find.byType(TextField);
    await tester.enterText(field, ' MiNi ');
    await tester.pumpAndSettle();
    expect(find.text('2 ürün'), findsOneWidget);
    expect(find.text('Max'), findsNothing);
    await tester.tap(find.text('Fiyat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1.000 USD ve üzeri'));
    await tester.pumpAndSettle();
    expect(find.text('1 ürün'), findsOneWidget);
    await tester.tap(find.text('Mini Plus'));
    await tester.pumpAndSettle();
    final route = ModalRoute.of(
      tester.element(find.byType(ProductDetailScreen)),
    );
    expect(route!.settings.arguments, same(products[1]));
    expect(find.text('Description 2'), findsOneWidget);
    expect(find.text('2 cm'), findsOneWidget);
    await tester.tap(find.byTooltip('Geri'));
    await tester.pumpAndSettle();
    expect(find.text('1 ürün'), findsOneWidget);
    expect(tester.widget<TextField>(field).controller!.text, ' MiNi ');
    await tester.tap(find.text('1.000 USD ve üzeri'));
    await tester.pumpAndSettle();
    await tester.enterText(field, 'xyz');
    await tester.pumpAndSettle();
    expect(find.text('Ürün bulunamadı'), findsOneWidget);
    expect(find.text('Başka bir ürün adı deneyin.'), findsOneWidget);
    await tester.tap(find.byTooltip('Aramayı temizle'));
    await tester.pumpAndSettle();
    expect(find.text('3 ürün'), findsOneWidget);
  });

  testWidgets('Yükleme ve veri hatası', (tester) async {
    final result = Completer<List<Product>>();
    await tester.pumpWidget(
      MaterialApp(
        home: CatalogScreen(products: result.future, cart: Cart()),
      ),
    );
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    result.completeError(const FormatException());
    await tester.pumpAndSettle();
    expect(find.textContaining('Katalog yüklenemedi'), findsOneWidget);
  });

  testWidgets('Dar ekranda uzun ad ve büyütülmüş metin', (tester) async {
    await show(tester, [
      sample(4, 'Long model name with many words', r'$2,499'),
    ], scale: 1.5);
    expect(find.text('1 ürün'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
