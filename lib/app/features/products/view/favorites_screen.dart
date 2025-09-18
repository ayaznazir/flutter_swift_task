import  'package:flutter/material.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/utils/size_utils.dart';
import  '../../../core/ui_components/custom_drawer.dart';
import  '../viewmodel/product_providers.dart';
import  'product_card.dart';
import  'view_toggle_buttons.dart';

class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen> {
  bool _isGridView = true;

  @override
  Widget build(BuildContext context) {
    final productsState = ref.watch(productsProvider);
    final favoriteProducts = productsState.products
        .where((product) => productsState.favorites.contains(product.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites'),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          ViewToggleButtons(
            isGridView: _isGridView,
            onToggle: () {
              setState(() {
                _isGridView = !_isGridView;
              });
            },
          ),
          const SizedBox(width: AppConstants.defaultPadding),
        ],
      ),
      drawer: const CustomDrawer(),
      body: favoriteProducts.isEmpty
          ? _buildEmptyState()
          : _buildFavoritesList(favoriteProducts, productsState),
    );
  }

  Widget _buildFavoritesList(List favoriteProducts, ProductsState state) {
    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(productsProvider.notifier).loadProducts(refresh: true);
      },
      child: _isGridView ? _buildGridView(favoriteProducts, state) : _buildListView(favoriteProducts, state),
    );
  }

  Widget _buildGridView(List favoriteProducts, ProductsState state) {
    return MasonryGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: AppConstants.mainAxisSpacing,
      crossAxisSpacing: AppConstants.crossAxisSpacing,
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: favoriteProducts.length,
      itemBuilder: (context, index) {
        final product = favoriteProducts[index];
        return ProductCard(
          product: product,
          isFavorite: state.favorites.contains(product.id),
          onTap: () {
            // TODO: Navigate to product detail
          },
          onFavoriteToggle: () {
            ref.read(productsProvider.notifier).toggleFavorite(product.id);
          },
        );
      },
    );
  }

  Widget _buildListView(List favoriteProducts, ProductsState state) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: favoriteProducts.length,
      itemBuilder: (context, index) {
        final product = favoriteProducts[index];
        return Card(
          margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
              child: Image.network(
                product.primaryImage,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60,
                    height: 60,
                    color: AppColors.dividerLight,
                    child: const Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),
            title: Text(
              product.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.formattedPrice,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  product.shortDescription,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
            trailing: IconButton(
              icon: Icon(
                state.favorites.contains(product.id)
                    ? Icons.favorite
                    : Icons.favorite_border,
                color: state.favorites.contains(product.id)
                    ? AppColors.favoriteActive
                    : AppColors.favoriteInactive,
              ),
              onPressed: () {
                ref.read(productsProvider.notifier).toggleFavorite(product.id);
              },
            ),
            onTap: () {
              // TODO: Navigate to product detail
            },
          ),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 80,
            color: AppColors.textTertiaryLight,
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Text(
            'No Favorites Yet',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            'Start adding products to your favorites',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textTertiaryLight,
            ),
          ),
          const SizedBox(height: AppConstants.largePadding),
          ElevatedButton.icon(
            onPressed: () {
              // Navigate to products
            },
            icon: const Icon(Icons.shopping_bag),
            label: const Text('Browse Products'),
          ),
        ],
      ),
    );
  }
}
