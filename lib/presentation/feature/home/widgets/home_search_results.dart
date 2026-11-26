import 'package:crafty_bay/core/app_strings.dart';
import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:crafty_bay/domain/entities/category.dart';
import 'package:crafty_bay/domain/entities/product.dart';
import 'package:crafty_bay/presentation/core/category_card.dart';
import 'package:crafty_bay/presentation/core/product_card.dart';
import 'package:crafty_bay/presentation/feature/categories/provider/category_provider.dart';
import 'package:crafty_bay/presentation/feature/home/provider/brand_provider.dart';
import 'package:crafty_bay/presentation/feature/home/provider/product_provider.dart';
import 'package:crafty_bay/presentation/feature/product_details/view/product_details_api_page.dart';
import 'package:crafty_bay/presentation/feature/wishlist/provider/wishlist_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Live search results shown on Home while the user has a non-empty query.
class HomeSearchResults extends StatelessWidget {
  const HomeSearchResults({
    super.key,
    required this.query,
    required this.onCategoryTap,
    required this.onClear,
  });

  final String query;
  final ValueChanged<Category> onCategoryTap;
  final VoidCallback onClear;

  void _openProduct(BuildContext context, Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ProductDetailsApiPage(productId: product.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final trimmed = query.trim();
    final needle = trimmed.toLowerCase();

    return Consumer3<ProductProvider, CategoryProvider, BrandProvider>(
      builder: (context, productProvider, categoryProvider, brandProvider, _) {
        final isStillLoading =
            productProvider.isLoading &&
            productProvider.products.isEmpty &&
            categoryProvider.categories.isEmpty &&
            brandProvider.brands.isEmpty;

        if (isStillLoading) {
          return const Padding(
            padding: EdgeInsets.all(40),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final matchedProducts = productProvider.products.where((p) {
          return p.title.toLowerCase().contains(needle) ||
              p.description.toLowerCase().contains(needle) ||
              p.slug.toLowerCase().contains(needle);
        }).toList();

        final matchedCategories = categoryProvider.categories.where((cat) {
          return cat.title.toLowerCase().contains(needle) ||
              cat.slug.toLowerCase().contains(needle);
        }).toList();

        final matchedBrands = brandProvider.brands.where((b) {
          return b.title.toLowerCase().contains(needle) ||
              b.slug.toLowerCase().contains(needle);
        }).toList();

        final totalCount =
            matchedProducts.length +
            matchedCategories.length +
            matchedBrands.length;

        if (totalCount == 0) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: c.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.search_off_rounded,
                    size: 32,
                    color: c.primary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'No results for "$trimmed"',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: c.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Try searching with another product, brand, or category name.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: c.textSecondary),
                ),
                const SizedBox(height: 14),
                TextButton(
                  onPressed: onClear,
                  child: const Text('Clear search'),
                ),
              ],
            ),
          );
        }

        final tileSize = CategoryCard.tileSize(context);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                '$totalCount ${totalCount == 1 ? 'result' : 'results'} for "$trimmed"',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: c.textSecondary,
                ),
              ),
            ),
            if (matchedCategories.isNotEmpty) ...[
              const SizedBox(height: 16),
              _SearchSectionLabel(title: AppStrings.categories),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < matchedCategories.length; i++) ...[
                      if (i > 0) const SizedBox(width: 12),
                      CategoryCard(
                        iconUrl: matchedCategories[i].icon,
                        name: matchedCategories[i].title,
                        size: tileSize,
                        onTap: () => onCategoryTap(matchedCategories[i]),
                      ),
                    ],
                  ],
                ),
              ),
            ],
            if (matchedBrands.isNotEmpty) ...[
              const SizedBox(height: 18),
              _SearchSectionLabel(title: AppStrings.brands),
              const SizedBox(height: 10),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < matchedBrands.length; i++) ...[
                      if (i > 0) const SizedBox(width: 12),
                      CategoryCard(
                        iconUrl: matchedBrands[i].icon,
                        name: matchedBrands[i].title,
                        size: tileSize,
                      ),
                    ],
                  ],
                ),
              ),
            ],
            if (matchedProducts.isNotEmpty) ...[
              const SizedBox(height: 18),
              _SearchSectionLabel(title: AppStrings.product),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    const crossAxisCount = 2;
                    const spacing = 12.0;
                    final cellWidth =
                        (constraints.maxWidth -
                            spacing * (crossAxisCount - 1)) /
                        crossAxisCount;

                    return Consumer<WishlistProvider>(
                      builder: (context, wishlist, _) => GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: matchedProducts.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: spacing,
                          mainAxisSpacing: spacing,
                          mainAxisExtent: ProductCard.tileHeight(
                            context,
                            width: cellWidth,
                          ),
                        ),
                        itemBuilder: (_, i) {
                          final product = matchedProducts[i];
                          return ProductCard(
                            image: NetworkImage(
                              product.photos.isNotEmpty
                                  ? product.photos.first
                                  : '',
                            ),
                            title: product.title,
                            price:
                                '${AppStrings.currencySymbol}${product.currentPrice}',
                            isWished: wishlist.isWished(product.id),
                            onTap: () => _openProduct(context, product),
                            onWishTap: () => wishlist.toggle(product.id),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _SearchSectionLabel extends StatelessWidget {
  const _SearchSectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: context.colors.textPrimary,
        ),
      ),
    );
  }
}
