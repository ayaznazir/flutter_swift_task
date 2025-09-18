import  'package:flutter/material.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  'package:go_router/go_router.dart';
import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/utils/size_utils.dart';
import  '../../products/viewmodel/product_providers.dart';
import  '../../products/view/product_card.dart';

class FavoritesSection extends ConsumerWidget {
  const FavoritesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productsProvider);
    
    // If products are not loaded yet, show loading state
    if (productsState.isLoading && productsState.products.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.favorite,
                    color: AppColors.favoriteActive,
                  ),
                  const SizedBox(width: AppConstants.defaultPadding),
                  Text(
                    'Favorites',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.defaultPadding),
              const Center(
                child: CircularProgressIndicator(),
              ),
            ],
          ),
        ),
      );
    }
    
    final favoriteProducts = productsState.products
        .where((product) => productsState.favorites.contains(product.id))
        .toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.favorite,
                  color: AppColors.favoriteActive,
                ),
                const SizedBox(width: AppConstants.defaultPadding),
                Text(
                  'Favorites',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (favoriteProducts.isNotEmpty)
                  TextButton(
                    onPressed: () {
                      context.go('/favorites');
                    },
                    child: const Text('View All'),
                  ),
              ],
            ),
            
            const SizedBox(height: AppConstants.defaultPadding),
            
            if (favoriteProducts.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.largePadding),
                decoration: BoxDecoration(
                  color: AppColors.dividerLight.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 48,
                      color: AppColors.textTertiaryLight,
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                    Text(
                      'No favorites yet',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondaryLight,
                      ),
                    ),
                    const SizedBox(height: AppConstants.smallPadding),
                    Text(
                      'Start adding products to your favorites',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textTertiaryLight,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.go('/products');
                      },
                      icon: const Icon(Icons.shopping_bag),
                      label: const Text('Browse Products'),
                    ),
                  ],
                ),
              )
            else
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: favoriteProducts.length,
                  itemBuilder: (context, index) {
                    final product = favoriteProducts[index];
                    return Container(
                      width: 150,
                      margin: const EdgeInsets.only(right: AppConstants.defaultPadding),
                      child: ProductCard(
                        product: product,
                        isFavorite: productsState.favorites.contains(product.id),
                        onTap: () {
                          context.go('/products/detail/${product.id}');
                        },
                        onFavoriteToggle: () {
                          ref.read(productsProvider.notifier).toggleFavorite(product.id);
                        },
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
