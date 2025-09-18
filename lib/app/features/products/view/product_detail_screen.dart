import  'package:flutter/material.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  'package:cached_network_image/cached_network_image.dart';
import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/utils/size_utils.dart';
import  '../viewmodel/product_providers.dart';
import  'review_card.dart';
import  'product_image_carousel.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  final int productId;

  const ProductDetailScreen({
    super.key,
    required this.productId,
  });

  @override
  ConsumerState<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(productDetailProvider(widget.productId).notifier)
          .loadProductDetail(widget.productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final productDetailState = ref.watch(productDetailProvider(widget.productId));
    final productsState = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          IconButton(
            icon: Icon(
              productsState.favorites.contains(widget.productId)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: productsState.favorites.contains(widget.productId)
                  ? AppColors.favoriteActive
                  : AppColors.favoriteInactive,
            ),
            onPressed: () {
              ref.read(productsProvider.notifier).toggleFavorite(widget.productId);
            },
          ),
        ],
      ),
      body: productDetailState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : productDetailState.error != null
              ? _buildErrorState(productDetailState.error!)
              : productDetailState.productDetail != null
                  ? _buildProductDetail(productDetailState.productDetail!)
                  : const Center(child: Text('No product found')),
    );
  }

  Widget _buildProductDetail(productDetail) {
    final product = productDetail.product;
    
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product Images
          ProductImageCarousel(images: product.images),
          
          // Product Info
          Padding(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  product.title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const SizedBox(height: AppConstants.smallPadding),
                
                // Price
                Text(
                  product.formattedPrice,
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                
                const SizedBox(height: AppConstants.defaultPadding),
                
                // Category
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.defaultPadding,
                    vertical: AppConstants.smallPadding,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  ),
                  child: Text(
                    product.category.name,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                
                const SizedBox(height: AppConstants.largePadding),
                
                // Description
                _buildDescriptionSection(product.description),
                
                const SizedBox(height: AppConstants.largePadding),
                
                // Reviews Section
                _buildReviewsSection(productDetail),
                
                const SizedBox(height: AppConstants.largePadding),
                
                // Related Products
                if (productDetail.relatedProducts.isNotEmpty)
                  _buildRelatedProductsSection(productDetail.relatedProducts),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionSection(String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Description',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        Text(
          description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildReviewsSection(productDetail) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Reviews',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: AppConstants.defaultPadding),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.smallPadding,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: AppColors.ratingActive.withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.star,
                    size: 16,
                    color: AppColors.ratingActive,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    productDetail.averageRating.toStringAsFixed(1),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.ratingActive,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppConstants.smallPadding),
            Text(
              '(${productDetail.totalReviews} reviews)',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondaryLight,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: AppConstants.defaultPadding),
        
        if (productDetail.reviews.isEmpty)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(AppConstants.largePadding),
            decoration: BoxDecoration(
              color: AppColors.dividerLight.withOpacity(0.5),
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            ),
            child: Text(
              'No reviews yet. Be the first to review this product!',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondaryLight,
              ),
              textAlign: TextAlign.center,
            ),
          )
        else
          ...productDetail.reviews.map((review) => Padding(
            padding: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
            child: ReviewCard(review: review),
          )),
      ],
    );
  }

  Widget _buildRelatedProductsSection(List relatedProducts) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Related Products',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: relatedProducts.length,
            itemBuilder: (context, index) {
              final product = relatedProducts[index];
              return Container(
                width: 150,
                margin: const EdgeInsets.only(right: AppConstants.defaultPadding),
                child: Card(
                  child: InkWell(
                    onTap: () {
                      // Navigate to product detail
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => ProductDetailScreen(productId: product.id),
                        ),
                      );
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(AppConstants.borderRadius),
                              topRight: Radius.circular(AppConstants.borderRadius),
                            ),
                            child: CachedNetworkImage(
                              imageUrl: product.primaryImage,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorWidget: (context, url, error) => Container(
                                color: AppColors.dividerLight,
                                child: const Icon(Icons.image_not_supported),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppConstants.smallPadding),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                product.formattedPrice,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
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
            'Failed to load product',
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
              ref.read(productDetailProvider(widget.productId).notifier)
                  .loadProductDetail(widget.productId);
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
