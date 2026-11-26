import 'package:crafty_bay/core/app_strings.dart';
import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:crafty_bay/presentation/core/category_card.dart';
import 'package:crafty_bay/presentation/feature/home/provider/brand_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// All brands in a 4-column grid under a titled app bar.
class BrandsPage extends StatefulWidget {
  const BrandsPage({super.key});

  @override
  State<BrandsPage> createState() => _BrandsPageState();
}

class _BrandsPageState extends State<BrandsPage> {
  static const int _columns = 4;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<BrandProvider>(context, listen: false);
    if (provider.brands.isEmpty) {
      Future.microtask(provider.fetchBrands);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final tileSize = CategoryCard.tileSize(context);

    return Scaffold(
      backgroundColor: c.background,
      appBar: AppBar(
        backgroundColor: c.background,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: c.textPrimary),
        title: Text(
          AppStrings.brands,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: c.textPrimary,
          ),
        ),
      ),
      body: Consumer<BrandProvider>(
        builder: (_, provider, _) {
          if (provider.isLoading && provider.brands.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          if (provider.errorMessage.isNotEmpty && provider.brands.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(provider.errorMessage),
                  TextButton(
                    onPressed: provider.fetchBrands,
                    child: const Text(AppStrings.retry),
                  ),
                ],
              ),
            );
          }
          final brands = provider.brands;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: _columns,
              mainAxisSpacing: 16,
              mainAxisExtent: CategoryCard.tileHeight(context, size: tileSize),
            ),
            itemCount: brands.length,
            itemBuilder: (_, i) => Align(
              alignment: Alignment.topCenter,
              child: CategoryCard(
                iconUrl: brands[i].icon,
                name: brands[i].title,
                size: tileSize,
              ),
            ),
          );
        },
      ),
    );
  }
}
