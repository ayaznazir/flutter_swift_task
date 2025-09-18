import  'package:dio/dio.dart';
import  '../../../core/utils/size_utils.dart';
import  '../../../core/logic/data_state/result.dart';
import  '../model/product_model.dart';
import  '../../authentication/model/user_model.dart';

abstract class ApiService {
  Future<Result<List<ProductModel>>> getProducts({
    int? limit,
    int? offset,
    int? categoryId,
  });
  
  Future<Result<ProductDetailModel>> getProductDetail(int productId);
  
  Future<Result<List<CategoryModel>>> getCategories();
  
  Future<Result<AuthResponse>> login(LoginRequest request);
  
  Future<Result<AuthResponse>> register(RegisterRequest request);
  
  Future<Result<UserModel>> getUserProfile(String token);
  
  Future<Result<UserModel>> updateUserProfile(String token, UserModel user);
}

class ApiServiceImpl implements ApiService {
  late final Dio _dio;

  ApiServiceImpl() {
    _dio = Dio(BaseOptions(
      baseUrl: AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
  }

  @override
  Future<Result<List<ProductModel>>> getProducts({
    int? limit,
    int? offset,
    int? categoryId,
  }) async {
    try {
      final queryParams = <String, dynamic>{};
      if (limit != null) queryParams['limit'] = limit;
      if (offset != null) queryParams['offset'] = offset;
      if (categoryId != null) queryParams['categoryId'] = categoryId;

      final response = await _dio.get(
        AppConstants.productsEndpoint,
        queryParameters: queryParams,
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final products = data
            .map((json) => ProductModel.fromJson(json))
            .toList();
        return Success(products);
      } else {
        return const Failure('Failed to fetch products');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<ProductDetailModel>> getProductDetail(int productId) async {
    try {
      final response = await _dio.get(
        '${AppConstants.productsEndpoint}/$productId',
      );

      if (response.statusCode == 200) {
        final product = ProductModel.fromJson(response.data);
        
        // Generate dummy reviews for demonstration
        final reviews = _generateDummyReviews(productId);
        
        // Get related products (same category)
        final relatedProductsResult = await getProducts(
          limit: 4,
          categoryId: product.category.id,
        );
        
        final relatedProducts = relatedProductsResult.data
            ?.where((p) => p.id != productId)
            .take(3)
            .toList() ?? [];

        final productDetail = ProductDetailModel(
          product: product,
          reviews: reviews,
          relatedProducts: relatedProducts,
        );

        return Success(productDetail);
      } else {
        return const Failure('Failed to fetch product details');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<List<CategoryModel>>> getCategories() async {
    try {
      final response = await _dio.get(AppConstants.categoriesEndpoint);

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        final categories = data
            .map((json) => CategoryModel.fromJson(json))
            .toList();
        return Success(categories);
      } else {
        return const Failure('Failed to fetch categories');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<AuthResponse>> login(LoginRequest request) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: request.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final authResponse = AuthResponse.fromJson(response.data);
        return Success(authResponse);
      } else {
        return const Failure('Login failed');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<AuthResponse>> register(RegisterRequest request) async {
    try {
      final response = await _dio.post(
        '/auth/register',
        data: request.toJson(),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final authResponse = AuthResponse.fromJson(response.data);
        return Success(authResponse);
      } else {
        return const Failure('Registration failed');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<UserModel>> getUserProfile(String token) async {
    try {
      final response = await _dio.get(
        '/auth/profile',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        final user = UserModel.fromJson(response.data);
        return Success(user);
      } else {
        return const Failure('Failed to fetch user profile');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  @override
  Future<Result<UserModel>> updateUserProfile(String token, UserModel user) async {
    try {
      final response = await _dio.put(
        '/auth/profile',
        data: user.toJson(),
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );

      if (response.statusCode == 200) {
        final updatedUser = UserModel.fromJson(response.data);
        return Success(updatedUser);
      } else {
        return const Failure('Failed to update user profile');
      }
    } catch (e) {
      return Failure('Network error: ${e.toString()}');
    }
  }

  List<ReviewModel> _generateDummyReviews(int productId) {
    final dummyReviews = [
      {
        'id': 1,
        'userId': 'user1',
        'userName': 'Alex Johnson',
        'userAvatar': 'https://i.pravatar.cc/150?img=1',
        'rating': 5,
        'comment': 'Excellent product! Highly recommended.',
        'createdAt': DateTime.now().subtract(const Duration(days: 2)),
      },
      {
        'id': 2,
        'userId': 'user2',
        'userName': 'Sarah Wilson',
        'userAvatar': 'https://i.pravatar.cc/150?img=2',
        'rating': 4,
        'comment': 'Great quality and fast shipping.',
        'createdAt': DateTime.now().subtract(const Duration(days: 5)),
      },
      {
        'id': 3,
        'userId': 'user3',
        'userName': 'Mike Chen',
        'userAvatar': 'https://i.pravatar.cc/150?img=3',
        'rating': 5,
        'comment': 'Perfect! Exactly as described.',
        'createdAt': DateTime.now().subtract(const Duration(days: 7)),
      },
    ];

    return dummyReviews
        .map((review) => ReviewModel.fromJson(review))
        .toList();
  }
}