import  'package:flutter/material.dart';
import  'package:flutter_swift_task/app/features/products/view/product_card.dart';
import  'package:flutter_swift_task/app/features/products/view/product_shimmer.dart';
import  'package:flutter_swift_task/app/features/products/view/search_bar_widget.dart';
import  'package:flutter_swift_task/app/features/products/view/view_toggle_buttons.dart';
import  'package:go_router/go_router.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/ui_components/custom_drawer.dart';
import  '../../../core/ui_components/primary_card.dart';
import  '../../../core/utils/size_utils.dart';
import  '../../../core/utils/app_translation.dart';
import  '../viewmodel/product_providers.dart';


class ProductListingScreen extends ConsumerStatefulWidget {
  const ProductListingScreen({super.key});

  @override
  ConsumerState<ProductListingScreen> createState() => _ProductListingScreenState();
}

class _ProductListingScreenState extends ConsumerState<ProductListingScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isGridView = true;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      ref.read(productsProvider.notifier).loadProducts();
    }
  }

  @override
  Widget build(BuildContext context) {
    final productsState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslation.products),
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
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const SearchBarWidget(),
          ),
          
          // Products Grid/List
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await ref.read(productsProvider.notifier).loadProducts(refresh: true);
              },
              child: _buildProductsList(productsState),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsList(ProductsState state) {
    if (state.isLoading && state.products.isEmpty) {
      return _isGridView ? _buildGridViewShimmer() : _buildListViewShimmer();
    }

    if (state.products.isEmpty && !state.isLoading) {
      return _buildEmptyState();
    }

    if (state.error != null && state.products.isEmpty) {
      return _buildErrorState(state.error!);
    }

    return _isGridView ? _buildGridView(state) : _buildListView(state);
  }

  Widget _buildGridView(ProductsState state) {
    return MasonryGridView.count(
      controller: _scrollController,
      crossAxisCount: 2,
      mainAxisSpacing: AppConstants.mainAxisSpacing,
      crossAxisSpacing: AppConstants.crossAxisSpacing,
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: state.products.length + (state.isLoading ? 2 : 0),
      itemBuilder: (context, index) {
        if (index >= state.products.length) {
          return const ProductShimmer();
        }
        
        final product = state.products[index];
        return ProductCard(
          product: product,
          isFavorite: state.favorites.contains(product.id),
          onTap: () {
            context.go('/products/detail/${product.id}');
          },
          onFavoriteToggle: () {
            ref.read(productsProvider.notifier).toggleFavorite(product.id);
          },
        );
      },
    );
  }

  Widget _buildListView(ProductsState state) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: state.products.length + (state.isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index >= state.products.length) {
          return const Padding(
            padding: EdgeInsets.all(AppConstants.defaultPadding),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        
        final product = state.products[index];
        return PrimaryCardWithImage(
          imageUrl: product.primaryImage,
          imageHeight: AppConstants.largeImageSize,
          margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
          onTap: () {
            context.go('/products/detail/${product.id}');
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Title
              Text(
                product.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: AppConstants.smallSpace),
              
              // Category
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.smallSpace,
                  vertical: AppConstants.minorSpace,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppConstants.smallRadius),
                ),
                child: Text(
                  product.category.name,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              
              const SizedBox(height: AppConstants.smallSpace),
              
              // Rating
              Row(
                children: [
                  const Icon(
                    Icons.star,
                    color: AppColors.accent,
                    size: AppConstants.smallIcon,
                  ),
                  const SizedBox(width: AppConstants.minorSpace),
                  Text(
                    product.rating.rate.toString(),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: AppConstants.minorSpace),
                  Text(
                    '(${product.rating.count})',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondaryLight,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: AppConstants.mediumSpace),
              
              // Price and Favorite Button
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product.formattedPrice,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Consumer(
                    builder: (context, ref, child) {
                      final isFavorite = ref.watch(isFavoriteProvider(product.id));
                      
                      return IconButton(
                        icon: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_outline,
                          color: isFavorite ? AppColors.favoriteActive : AppColors.textSecondaryLight,
                        ),
                        onPressed: () {
                          ref.read(favoritesProvider.notifier).toggleFavorite(product.id);
                          
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isFavorite ? AppTranslation.removedFromFavorites : AppTranslation.addedToFavorites,
                              ),
                              duration: const Duration(seconds: 2),
                              backgroundColor: isFavorite ? AppColors.favoriteActive : AppColors.secondary,
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildGridViewShimmer() {
    return MasonryGridView.count(
      crossAxisCount: 2,
      mainAxisSpacing: AppConstants.mainAxisSpacing,
      crossAxisSpacing: AppConstants.crossAxisSpacing,
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: 6,
      itemBuilder: (context, index) => const ProductShimmer(),
    );
  }

  Widget _buildListViewShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppConstants.defaultPadding),
      itemCount: 6,
      itemBuilder: (context, index) => const Card(
        margin: EdgeInsets.only(bottom: AppConstants.defaultPadding),
        child: ListTile(
          leading: SizedBox(
            width: 60,
            height: 60,
            child: ProductShimmer(),
          ),
          title: ProductShimmer(),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductShimmer(),
              SizedBox(height: 4),
              ProductShimmer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.shopping_bag_outlined,
            size: 80,
            color: AppColors.textTertiaryLight,
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Text(
            AppTranslation.noProductsFound,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textSecondaryLight,
            ),
          ),
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            AppTranslation.tryRefreshing,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textTertiaryLight,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(String error) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 80,
            color: AppColors.error,
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          Text(
            AppTranslation.somethingWentWrong,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.error,
            ),
          ),
          const SizedBox(height: AppConstants.smallPadding),
          Text(
            error,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondaryLight,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppConstants.defaultPadding),
          ElevatedButton(
            onPressed: () {
              ref.read(productsProvider.notifier).loadProducts(refresh: true);
            },
            child: Text(AppTranslation.retry),
          ),
        ],
      ),
    );
  }
}
