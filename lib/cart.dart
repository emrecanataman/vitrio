import 'models/product.dart';

int priceCents(Product product) {
  if (product.currency != 'USD' ||
      !RegExp(r'^\$\d{1,3}(,\d{3})*$').hasMatch(product.price)) {
    throw const FormatException('Geçersiz USD fiyatı');
  }
  return int.parse(product.price.substring(1).replaceAll(',', '')) * 100;
}

String displayPrice(Product product) => product.price;

class Cart {
  final Map<int, ({Product product, int quantity})> items = {};
  int get count => items.values.fold(0, (sum, item) => sum + item.quantity);
  int get totalCents => items.values.fold(
    0,
    (sum, item) => sum + priceCents(item.product) * item.quantity,
  );
  void add(Product product) {
    priceCents(product);
    final old = items[product.id];
    items[product.id] = (product: product, quantity: (old?.quantity ?? 0) + 1);
  }

  void decrease(int id) {
    final old = items[id];
    if (old == null) return;
    if (old.quantity == 1) {
      items.remove(id);
    } else {
      items[id] = (product: old.product, quantity: old.quantity - 1);
    }
  }

  void remove(int id) => items.remove(id);
  void clear() => items.clear();
}
