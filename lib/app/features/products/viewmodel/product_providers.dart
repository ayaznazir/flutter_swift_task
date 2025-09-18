import  'package:flutter_riverpod/flutter_riverpod.dart';
import  '../../../core/providers/providers.dart';
import  '../model/product_model.dart';
import  '../../../core/providers/local_storage_provider.dart';
import  '../repository/product_repository.dart';

// Products State
class ProductsState {
  final bool isLoading;
  final List<ProductModel> products;
  final List<int> favorites;
  final String? error;
  final bool hasMore;
  final int currentPage;

  const ProductsState({
    this.isLoading = false,
    this.products = const [],
    this.favorites = const [],
    this.error,
    this.hasMore = true,
    this.currentPage = 0,
  });

  ProductsState copyWith({
    bool? isLoading,
    List<ProductModel>? products,
    List<int>? favorites,
    String? error,
    bool? hasMore,
    int? currentPage,
  }) {
    return ProductsState(
      isLoading: isLoading ?? this.isLoading,
      products: products ?? this.products,
      favorites: favorites ?? this.favorites,
      error: error,
      hasMore: hasMore ?? this.hasMore,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

// Products Notifier
class ProductsNotifier extends StateNotifier<ProductsState> {
  final ProductRepository _productRepository;
  final StorageService _storageService;

  ProductsNotifier(this._productRepository, this._storageService) 
      : super(const ProductsState()) {
    _loadFavorites();
    loadProducts();
  }

  Future<void> _loadFavorites() async {
    final favorites = await _storageService.getFavorites();
    state = state.copyWith(favorites: favorites);
  }

  Future<void> loadProducts({bool refresh = false}) async {
    if (refresh) {
      state = state.copyWith(
        isLoading: true,
        products: [],
        currentPage: 0,
        hasMore: true,
        error: null,
      );
    } else if (state.isLoading || !state.hasMore) {
      return;
    } else {
      state = state.copyWith(isLoading: true, error: null);
    }

    final result = await _productRepository.getProducts(
      limit: 20,
      offset: refresh ? 0 : state.currentPage * 20,
    );

    result.when(
      success: (newProducts) {
        final updatedProducts = refresh 
            ? newProducts 
            : [...state.products, ...newProducts];
        
        state = state.copyWith(
          isLoading: false,
          products: updatedProducts,
          currentPage: refresh ? 1 : state.currentPage + 1,
          hasMore: newProducts.length == 20,
        );
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to load products: $failure',
        );
      },
    );
  }

  Future<void> toggleFavorite(int productId) async {
    final currentFavorites = List<int>.from(state.favorites);
    
    if (currentFavorites.contains(productId)) {
      currentFavorites.remove(productId);
    } else {
      currentFavorites.add(productId);
    }
    
    await _storageService.saveFavorites(currentFavorites);
    state = state.copyWith(favorites: currentFavorites);
  }

  bool isFavorite(int productId) {
    return state.favorites.contains(productId);
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Product Detail State
class ProductDetailState {
  final bool isLoading;
  final ProductDetailModel? productDetail;
  final String? error;

  const ProductDetailState({
    this.isLoading = false,
    this.productDetail,
    this.error,
  });

  ProductDetailState copyWith({
    bool? isLoading,
    ProductDetailModel? productDetail,
    String? error,
  }) {
    return ProductDetailState(
      isLoading: isLoading ?? this.isLoading,
      productDetail: productDetail ?? this.productDetail,
      error: error,
    );
  }
}

// Product Detail Notifier
class ProductDetailNotifier extends StateNotifier<ProductDetailState> {
  final ProductRepository _productRepository;

  ProductDetailNotifier(this._productRepository) : super(const ProductDetailState());

  Future<void> loadProductDetail(int productId) async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _productRepository.getProductDetail(productId);

    result.when(
      success: (productDetail) {
        state = state.copyWith(
          isLoading: false,
          productDetail: productDetail,
        );
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to load product detail: $failure',
        );
      },
    );
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Providers
final productsProvider = StateNotifierProvider<ProductsNotifier, ProductsState>((ref) {
  final productRepository = ref.watch(productRepositoryProvider);
  final storageService = ref.watch(storageServiceProvider);
  return ProductsNotifier(productRepository, storageService);
});

final productDetailProvider = StateNotifierProvider.family<ProductDetailNotifier, ProductDetailState, int>((ref, productId) {
  final productRepository = ref.watch(productRepositoryProvider);
  return ProductDetailNotifier(productRepository);
});

// Individual favorite provider for each product
final isFavoriteProvider = Provider.family<bool, int>((ref, productId) {
  final productsState = ref.watch(productsProvider);
  return productsState.favorites.contains(productId);
});

// Favorites provider alias for easier access
final favoritesProvider = productsProvider;
