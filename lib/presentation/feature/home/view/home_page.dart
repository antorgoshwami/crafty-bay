import 'package:crafty_bay/core/app_strings.dart';
import 'package:crafty_bay/core/theme/app_palette.dart';
import 'package:crafty_bay/domain/entities/category.dart';
import 'package:crafty_bay/presentation/data/dummy_data.dart';
import 'package:crafty_bay/presentation/feature/categories/provider/category_provider.dart';
import 'package:crafty_bay/presentation/feature/home/provider/brand_provider.dart';
import 'package:crafty_bay/presentation/feature/home/provider/product_provider.dart';
import 'package:crafty_bay/presentation/feature/home/provider/slide_provider.dart';
import 'package:crafty_bay/presentation/feature/home/widgets/home_api_product_section.dart';
import 'package:crafty_bay/presentation/feature/home/widgets/home_brand_section.dart';
import 'package:crafty_bay/presentation/feature/brands/view/brands_page.dart';
import 'package:crafty_bay/presentation/feature/categories/view/categories_page.dart';
import 'package:crafty_bay/presentation/feature/categories/view/category_products_page.dart';
import 'package:crafty_bay/presentation/feature/home/widgets/home_app_bar.dart';
import 'package:crafty_bay/presentation/feature/home/widgets/home_banner_carousel.dart';
import 'package:crafty_bay/presentation/feature/home/widgets/home_category_section.dart';
import 'package:crafty_bay/presentation/feature/home/widgets/home_product_section.dart';
import 'package:crafty_bay/presentation/feature/home/widgets/home_search_bar.dart';
import 'package:crafty_bay/presentation/feature/home/widgets/home_search_results.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (!mounted) return;
      Provider.of<SlideProvider>(context, listen: false).fetchSlides();
      Provider.of<CategoryProvider>(context, listen: false).fetchCategories();
      Provider.of<BrandProvider>(context, listen: false).fetchBrands();
      Provider.of<ProductProvider>(context, listen: false).fetchProducts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    setState(() => _searchQuery = value);
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
    FocusScope.of(context).unfocus();
  }

  void _openCategories(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CategoriesPage()),
    );
  }

  void _openBrands(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const BrandsPage()),
    );
  }

  void _openCategory(BuildContext context, Category category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CategoryProductsPage(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: ListView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            const HomeAppBar(),
            const SizedBox(height: 8),
            HomeSearchBar(
              controller: _searchController,
              showClear: _searchQuery.isNotEmpty,
              onChanged: _onSearchChanged,
              onSubmitted: _onSearchChanged,
              onClear: _clearSearch,
            ),
            const SizedBox(height: 16),
            if (_searchQuery.trim().isNotEmpty)
              HomeSearchResults(
                query: _searchQuery,
                onCategoryTap: (c) => _openCategory(context, c),
                onClear: _clearSearch,
              )
            else ...[
              const HomeBannerCarousel(),
              const SizedBox(height: 20),
              Consumer<CategoryProvider>(
                builder: (_, provider, _) {
                  if (provider.isLoading && provider.categories.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  return HomeCategorySection(
                    categories: provider.categories,
                    onSeeAllTap: () => _openCategories(context),
                    onCategoryTap: (c) => _openCategory(context, c),
                  );
                },
              ),
              const SizedBox(height: 8),
              Consumer<BrandProvider>(
                builder: (_, provider, _) {
                  if (provider.isLoading && provider.brands.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  return HomeBrandSection(
                    brands: provider.brands,
                    onSeeAllTap: () => _openBrands(context),
                  );
                },
              ),
              Consumer<ProductProvider>(
                builder: (_, provider, _) {
                  if (provider.isLoading && provider.products.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }

                  return HomeApiProductSection(
                    title: AppStrings.product,
                    products: provider.products,
                  );
                },
              ),
              const HomeProductSection(
                title: AppStrings.newArrival,
                products: DummyData.products,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
