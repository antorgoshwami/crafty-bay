import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:crafty_bay/presentation/core/product_card.dart';
import 'package:flutter/material.dart';

/// Reusable page that shows products in a 3-column grid under a titled
/// app bar with a back button.
class ProductGridPage extends StatelessWidget {
  const ProductGridPage({
    super.key,
    required this.title,
    required this.itemCount,
    required this.itemBuilder,
    this.crossAxisCount = 3,
  });

  final String title;
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBar(
        backgroundColor: c.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: c.textPrimary),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: c.textPrimary,
          ),
        ),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          const padding = 16.0;
          const spacing = 10.0;
          final cellWidth =
              (constraints.maxWidth -
                  padding * 2 -
                  spacing * (crossAxisCount - 1)) /
              crossAxisCount;

          return GridView.builder(
            padding: const EdgeInsets.all(padding),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,
              mainAxisExtent: ProductCard.tileHeight(context, width: cellWidth),
            ),
            itemCount: itemCount,
            itemBuilder: itemBuilder,
          );
        },
      ),
    );
  }
}
