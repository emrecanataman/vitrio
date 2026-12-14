// Flutter SDK Material (3.50.3).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

class CatalogImage extends StatelessWidget {
  const CatalogImage(this.source, {super.key, this.banner = false});
  final String source;
  final bool banner;

  @override
  Widget build(BuildContext context) {
    final file = Uri.tryParse(source)?.pathSegments.lastOrNull;
    final colors = Theme.of(context).colorScheme;
    return AspectRatio(
      aspectRatio: banner ? 2118 / 474 : 1,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          'assets/images/wantapi/$file',
          fit: BoxFit.contain,
          semanticLabel: banner ? 'Gift Store, C Store' : null,
          excludeFromSemantics: !banner,
          errorBuilder: (_, _, _) => ColoredBox(
            color: colors.surfaceContainerHighest,
            child: Icon(
              Icons.image_not_supported_outlined,
              semanticLabel: 'Görsel yüklenemedi',
              color: colors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
