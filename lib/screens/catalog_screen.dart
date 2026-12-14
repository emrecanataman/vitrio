// Flutter SDK Material (3.50.3).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../models/product.dart';
import '../cart.dart';
import 'cart_screen.dart';
import '../widgets/catalog_image.dart';
import 'product_detail_screen.dart';

enum _Price {
  all('Tüm fiyatlar'),
  low('500 USD altı'),
  mid('500–999 USD'),
  high('1.000 USD ve üzeri');

  const _Price(this.label);
  final String label;

  bool accepts(Product product) {
    if (this == all) return true;
    int amount;
    try {
      amount = priceCents(product) ~/ 100;
    } on FormatException {
      return false;
    }
    return this ==
        (amount < 500
            ? low
            : amount < 1000
            ? mid
            : high);
  }
}

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, required this.products, required this.cart});
  final Future<List<Product>> products;
  final Cart cart;
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final search = TextEditingController();
  _Price price = _Price.all;

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final type = theme.textTheme;
    final colors = theme.colorScheme;
    final query = search.text.trim().replaceAll('İ', 'i').toLowerCase();
    final filtered = price != _Price.all;
    final compact =
        MediaQuery.viewInsetsOf(context).bottom > 0 ||
        query.isNotEmpty ||
        filtered;
    return Scaffold(
      body: SafeArea(
        child: FutureBuilder(
          future: widget.products,
          builder: (context, snapshot) {
            if (snapshot.hasError)
              return const Center(
                child: Text(
                  'Katalog yüklenemedi.\nYerel ürün dosyasını kontrol edin.',
                  textAlign: TextAlign.center,
                ),
              );
            if (!snapshot.hasData)
              return const Align(
                alignment: Alignment.topCenter,
                child: LinearProgressIndicator(
                  semanticsLabel: 'Katalog yükleniyor',
                ),
              );
            final items = snapshot.requireData
                .where(
                  (p) =>
                      p.name.toLowerCase().contains(query) && price.accepts(p),
                )
                .toList();
            return NestedScrollView(
              headerSliverBuilder: (_, _) => [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              'assets/images/brand/vitrio-logo.png',
                              height: 44,
                              width: 144,
                              fit: BoxFit.contain,
                            ),
                            const Spacer(),
                            IconButton(
                              tooltip: 'Sepet, ${widget.cart.count} ürün',
                              onPressed: () => Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => CartScreen(
                                    cart: widget.cart,
                                    onChanged: () => setState(() {}),
                                  ),
                                ),
                              ).then((_) => setState(() {})),
                              icon: Badge(
                                backgroundColor: colors.secondary,
                                textColor: colors.onSecondary,
                                isLabelVisible: widget.cart.count > 0,
                                label: Text('${widget.cart.count}'),
                                child: const Icon(Icons.shopping_bag_outlined),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: TextField(
                                controller: search,
                                onChanged: (_) => setState(() {}),
                                textInputAction: TextInputAction.search,
                                decoration: InputDecoration(
                                  hintText: 'Ürün ara',
                                  hintStyle: TextStyle(
                                    color: colors.onSurfaceVariant,
                                  ),
                                  prefixIcon: const Icon(Icons.search),
                                  suffixIcon: search.text.isEmpty
                                      ? null
                                      : IconButton(
                                          tooltip: 'Aramayı temizle',
                                          icon: const Icon(Icons.close),
                                          onPressed: () =>
                                              setState(search.clear),
                                        ),
                                  filled: true,
                                  fillColor: colors.surfaceContainerHighest,
                                  contentPadding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide.none,
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(
                                      color: colors.primary,
                                      width: 2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            PopupMenuButton<_Price>(
                              tooltip: 'Fiyata göre filtrele',
                              initialValue: price,
                              onSelected: (value) =>
                                  setState(() => price = value),
                              itemBuilder: (_) => [
                                for (final p in _Price.values)
                                  PopupMenuItem(value: p, child: Text(p.label)),
                              ],
                              child: Container(
                                constraints: const BoxConstraints(
                                  minHeight: 48,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: colors.secondary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      filtered ? Icons.check : Icons.tune,
                                      size: 20,
                                      color: colors.onSecondary,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      'Fiyat',
                                      style: type.labelLarge!.copyWith(
                                        color: colors.onSecondary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        if (!compact) ...[
                          const SizedBox(height: 20),
                          const CatalogImage('banner.png', banner: true),
                        ],
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 12,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Semantics(
                              liveRegion: true,
                              child: Text(
                                '${items.length} ürün',
                                style: type.titleMedium,
                              ),
                            ),
                            if (filtered)
                              ActionChip(
                                label: Text(price.label),
                                avatar: const Icon(Icons.close),
                                tooltip: 'Fiyat filtresini kaldır',
                                onPressed: () =>
                                    setState(() => price = _Price.all),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              body: items.isEmpty
                  ? ListView(
                      padding: const EdgeInsets.all(20),
                      children: [
                        Text('Ürün bulunamadı', style: type.titleLarge),
                        const SizedBox(height: 8),
                        Text(
                          filtered
                              ? 'Fiyat aralığını değiştirin veya filtreyi kaldırın.'
                              : query.isEmpty
                              ? 'Katalogda henüz ürün yok.'
                              : 'Başka bir ürün adı deneyin.',
                        ),
                        if (query.isNotEmpty || filtered)
                          Align(
                            alignment: Alignment.centerLeft,
                            child: TextButton(
                              onPressed: () => setState(() {
                                search.clear();
                                price = _Price.all;
                              }),
                              child: const Text('Tüm ürünleri göster'),
                            ),
                          ),
                      ],
                    )
                  : LayoutBuilder(
                      builder: (_, bounds) {
                        final side = (bounds.maxWidth - 40 - 24) / 2;
                        final scale = MediaQuery.textScalerOf(context);
                        return GridView.builder(
                          key: ValueKey((query, price)),
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 24,
                                mainAxisSpacing: 24,
                                mainAxisExtent:
                                    side +
                                    30 +
                                    scale.scale(16) * 3.75 +
                                    scale.scale(14) * 2.7,
                              ),
                          itemCount: items.length,
                          itemBuilder: (_, index) => _ProductCard(
                            items[index],
                            widget.cart,
                            () => setState(() {}),
                          ),
                        );
                      },
                    ),
            );
          },
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard(this.product, this.cart, this.onChanged);
  final Product product;
  final Cart cart;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final type = theme.textTheme;
    return Semantics(
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          FocusScope.of(context).unfocus();
          Navigator.push(
            context,
            MaterialPageRoute<void>(
              settings: RouteSettings(arguments: product),
              builder: (_) =>
                  ProductDetailScreen(cart: cart, onChanged: onChanged),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(tag: product.id, child: CatalogImage(product.image)),
            const SizedBox(height: 10),
            Text(
              product.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: type.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              product.tagline,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: type.bodyMedium,
            ),
            const Spacer(),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                displayPrice(product),
                style: type.titleMedium!.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
