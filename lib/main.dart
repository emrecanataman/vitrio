// Flutter SDK Material (3.50.3).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'screens/catalog_screen.dart';
import 'cart.dart';
import 'services/product_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MaterialApp(
      title: 'Vitrio',
      debugShowCheckedModeBanner: false,
      theme: catalogTheme(),
      home: CatalogScreen(products: loadProducts(), cart: Cart()),
    ),
  );
}

ThemeData catalogTheme() {
  const ink = Color(0xFF232F3E);
  const teal = Color(0xFF337475);
  const scheme = ColorScheme.light(
    primary: teal,
    onPrimary: Colors.white,
    secondary: Color(0xFFFF9900),
    onSecondary: ink,
    surface: Colors.white,
    onSurface: ink,
    surfaceContainerHighest: Color(0xFFF2F2F2),
    onSurfaceVariant: Color(0xFF526170),
    surfaceTint: Colors.transparent,
  );
  final base = ThemeData(colorScheme: scheme).textTheme;
  return ThemeData(
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    textTheme: base.copyWith(
      headlineLarge: base.headlineLarge!.copyWith(
        fontSize: 38,
        fontWeight: FontWeight.w800,
        letterSpacing: -1.3,
      ),
      headlineSmall: base.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
      titleMedium: base.titleMedium!.copyWith(
        fontWeight: FontWeight.bold,
        height: 1.25,
      ),
      titleLarge: base.titleLarge!.copyWith(fontWeight: FontWeight.bold),
      bodyMedium: base.bodyMedium!.copyWith(
        color: scheme.onSurfaceVariant,
        height: 1.35,
      ),
    ),
    appBarTheme: const AppBarThemeData(
      backgroundColor: Colors.white,
      foregroundColor: ink,
      scrolledUnderElevation: 0,
    ),
  );
}
