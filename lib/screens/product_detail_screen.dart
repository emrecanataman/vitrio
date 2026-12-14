// Flutter SDK Material (3.50.3).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../cart.dart';
import '../widgets/catalog_image.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({
    super.key,
    required this.cart,
    required this.onChanged,
  });
  final Cart cart;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)!.settings.arguments as Product;
    final theme = Theme.of(context);
    final type = theme.textTheme;
    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () {
              cart.add(item);
              onChanged();
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Sepete eklendi')));
            },
            child: const Text('Sepete ekle'),
          ),
        ),
      ),
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Geri',
          icon: const BackButtonIcon(),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Ürün detayı'),
      ),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 380),
                child: Hero(tag: item.id, child: CatalogImage(item.image)),
              ),
            ),
            const SizedBox(height: 20),
            Text(item.name, style: type.headlineSmall),
            const SizedBox(height: 4),
            Text(
              item.tagline,
              style: type.bodyLarge!.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              displayPrice(item),
              style: type.titleLarge!.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text('Açıklama', style: type.titleMedium),
            const SizedBox(height: 8),
            Text(item.description, style: type.bodyLarge),
            if (item.specs.isNotEmpty) ...[
              const SizedBox(height: 24),
              Text('Teknik özellikler', style: type.titleMedium),
              const SizedBox(height: 8),
              for (final spec in item.specs.entries)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Text(spec.key, style: type.bodyMedium)),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: Text(
                          spec.value,
                          textAlign: TextAlign.end,
                          style: type.bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
