import 'package:flutter_test/flutter_test.dart';
import 'package:mini_catalog/cart.dart';
import 'package:mini_catalog/models/product.dart';

Product item(int id, String price) => Product(
  id: id,
  name: 'Ürün $id',
  tagline: '',
  description: '',
  price: price,
  currency: 'USD',
  image: '',
  specs: {},
);

void main() {
  test('Adet, toplam ve çıkarma', () {
    final cart = Cart();
    cart.add(item(1, r'$1,299'));
    cart.add(item(1, r'$1,299'));
    cart.add(item(2, r'$499'));
    expect(cart.count, 3);
    expect(cart.items.length, 2);
    expect(cart.totalCents, 309700);
    cart.decrease(1);
    expect(cart.totalCents, 179800);
    cart.remove(2);
    expect(cart.count, 1);
    cart.clear();
    expect(cart.totalCents, 0);
  });
  test('Geçersiz USD fiyatı reddedilir', () {
    expect(() => priceCents(item(1, 'bad')), throwsFormatException);
    expect(() => priceCents(item(1, r'$1.20')), throwsFormatException);
  });
}
