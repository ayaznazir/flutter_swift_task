import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/logic/data_state/result.dart';
import '../../../core/logic/repository/repo_network_helper.dart';
import '../../../core/providers/server_provider.dart';
import '../model/product_model.dart';

class ProductRepository with RepoNetworkHelper {
  static final provider = Provider<ProductRepository>((ref) {
    return ProductRepository(config: ref.watch(ServerProvider.repoConfigProvider));
  });

  @override
  final RepoNetworkConfig config;

  ProductRepository({
    required this.config,
  });

  Future<Result<List<ProductModel>>> getProducts({
    int? limit,
    int? offset,
    int? categoryId,
  }) async {
    try {
      final response = await getRequest(
        'products',
        queryParameters: {
          if (limit != null) 'limit': limit,
          if (offset != null) 'offset': offset,
          if (categoryId != null) 'categoryId': categoryId,
        },
      );
      
      if (response is List) {
        final products = response.map((item) => ProductModel.fromJson(item)).toList();
        return Success(products);
      }
      return Failure('Invalid response format: ${response.runtimeType}');
    } catch (e) {
      return Failure('Failed to fetch products: $e');
    }
  }

  Future<Result<ProductDetailModel>> getProductDetail(int productId) async {
    try {
      final response = await getRequest('products/$productId');
      
      if (response is Map<String, dynamic>) {
        // The API returns a single product, but ProductDetailModel expects a different structure
        // Let's create a ProductDetailModel with the product and dummy reviews/related products
        final product = ProductModel.fromJson(response);
        
        // Create dummy reviews for now (since the API doesn't provide them)
        final dummyReviews = <ReviewModel>[
          ReviewModel(
            id: 1,
            userId: '1',
            userName: 'John Doe',
            userAvatar: 'https://i.pravatar.cc/150?img=1',
            rating: 4,
            comment: 'Great product! Highly recommended.',
            createdAt: DateTime.now().subtract(const Duration(days: 5)),
          ),
          ReviewModel(
            id: 2,
            userId: '2',
            userName: 'Jane Smith',
            userAvatar: 'https://i.pravatar.cc/150?img=2',
            rating: 5,
            comment: 'Excellent quality and fast delivery.',
            createdAt: DateTime.now().subtract(const Duration(days: 3)),
          ),
        ];
        
        // Get some related products (products from the same category)
        final relatedProductsResult = await getProductsByCategoryId(product.category.id);
        final relatedProducts = relatedProductsResult.when(
          success: (products) => products.where((p) => p.id != productId).take(4).toList(),
          failure: (_) => <ProductModel>[],
        );
        
        final productDetail = ProductDetailModel(
          product: product,
          reviews: dummyReviews,
          relatedProducts: relatedProducts,
        );
        
        return Success(productDetail);
      }
      return Failure('Invalid response format: ${response.runtimeType}');
    } catch (e) {
      return Failure('Failed to fetch product detail: $e');
    }
  }

  Future<Result<List<ProductModel>>> searchProducts(String query) async {
    try {
      final response = await getRequest(
        'products',
        queryParameters: {'search': query},
      );
      
      if (response is List) {
        final products = response.map((item) => ProductModel.fromJson(item)).toList();
        return Success(products);
      }
      return Failure('Invalid response format');
    } catch (e) {
      return Failure('Failed to search products: $e');
    }
  }

  Future<Result<List<ProductModel>>> getProductsByCategory(String category) async {
    try {
      final response = await getRequest('products/category/$category');
      
      if (response is List) {
        final products = response.map((item) => ProductModel.fromJson(item)).toList();
        return Success(products);
      }
      return Failure('Invalid response format');
    } catch (e) {
      return Failure('Failed to fetch products by category: $e');
    }
  }

  Future<Result<List<ProductModel>>> getProductsByCategoryId(int categoryId) async {
    try {
      final response = await getRequest(
        'products',
        queryParameters: {'categoryId': categoryId},
      );
      
      if (response is List) {
        final products = response.map((item) => ProductModel.fromJson(item)).toList();
        return Success(products);
      }
      return Failure('Invalid response format');
    } catch (e) {
      return Failure('Failed to fetch products by category ID: $e');
    }
  }

  Future<Result<List<CategoryModel>>> getCategories() async {
    try {
      final response = await getRequest('categories');
      
      if (response is List) {
        final categories = response.map((item) => CategoryModel.fromJson(item)).toList();
        return Success(categories);
      }
      return Failure('Invalid response format');
    } catch (e) {
      return Failure('Failed to fetch categories: $e');
    }
  }
}
