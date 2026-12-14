// Flutter SDK Material (3.50.3).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../cart.dart';
import '../widgets/catalog_image.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key, required this.cart, required this.onChanged});
  final Cart cart;
  final VoidCallback onChanged;
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void change(VoidCallback action) {
    setState(action);
    widget.onChanged();
  }

  @override
  Widget build(BuildContext context) {
    final cart = widget.cart;
    final entries = cart.items.values.toList();
    final type = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Sepet')),
      body: entries.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Sepetiniz boş.'),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Kataloğa dön'),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: entries.length,
              itemBuilder: (context, index) {
                final entry = entries[index];
                final product = entry.product;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Row(
                    children: [
                      SizedBox(width: 76, child: CatalogImage(product.image)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product.name,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: type.titleMedium,
                            ),
                            Text(displayPrice(product)),
                            Wrap(
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                IconButton(
                                  tooltip: 'Adedi azalt',
                                  onPressed: () =>
                                      change(() => cart.decrease(product.id)),
                                  icon: const Icon(Icons.remove),
                                ),
                                Text(
                                  '${entry.quantity}',
                                  style: type.titleMedium,
                                ),
                                IconButton(
                                  tooltip: 'Adedi artır',
                                  onPressed: () =>
                                      change(() => cart.add(product)),
                                  icon: const Icon(Icons.add),
                                ),
                                IconButton(
                                  tooltip: 'Ürünü çıkar',
                                  onPressed: () =>
                                      change(() => cart.remove(product.id)),
                                  icon: const Icon(Icons.delete_outline),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      bottomNavigationBar: entries.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Toplam', style: type.titleLarge),
                        Text(
                          '\$${(cart.totalCents / 100).toStringAsFixed(2)}',
                          style: type.titleLarge,
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          change(cart.clear);
                          showDialog<void>(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Simülasyon tamamlandı'),
                              content: const Text('Gerçek ödeme yapılmadı.'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Tamam'),
                                ),
                              ],
                            ),
                          );
                        },
                        child: const Text('Siparişi tamamla'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
