import  'package:go_router/go_router.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  '../../features/splash/view/splash_screen.dart';
import  '../../features/authentication/viewmodel/auth_view_model.dart';
import  '../../features/onboarding/view/onboarding_screen.dart';
import  '../../features/authentication/view/login_screen.dart';
import  '../../features/authentication/view/register_screen.dart';
import  '../../features/products/view/product_listing_screen.dart';
import  '../../features/products/view/product_detail_screen.dart';
import  '../../features/products/view/favorites_screen.dart';
import  '../../features/profile/view/profile_screen.dart';
import  '../providers/providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(AuthViewModel.provider);
  final storageService = ref.watch(storageServiceProvider);

  // Always start with splash screen
  String getInitialLocation() {
    return '/splash';
  }

  return GoRouter(
    initialLocation: getInitialLocation(),
    debugLogDiagnostics: true,
    redirect: (context, state) async {
      final isAuthenticated = authState.hasData && authState.data != null;
      final isLoading = authState.isLoading;
      final currentPath = state.uri.path;

      // Allow splash screen to handle initial navigation
      if (currentPath == '/splash') {
        return null;
      }

      // Don't redirect while loading
      if (isLoading) {
        return null;
      }

      // Check onboarding completion status
      final isOnboardingCompleted = await storageService.isOnboardingCompleted();
      
      // If on onboarding screen and onboarding is completed, redirect to login
      if (currentPath == '/onboarding' && isOnboardingCompleted) {
        return '/auth/login';
      }
      
      // If not authenticated and not on onboarding/auth screens, check onboarding status
      if (!isAuthenticated && 
          !currentPath.startsWith('/auth') && 
          currentPath != '/onboarding') {
        if (!isOnboardingCompleted) {
          return '/onboarding';
        } else {
          return '/auth/login';
        }
      }

      // If not authenticated and trying to access protected routes, redirect to login
      if (!isAuthenticated && 
          (currentPath.startsWith('/products') || 
           currentPath.startsWith('/profile') || 
           currentPath.startsWith('/favorites'))) {
        return '/auth/login';
      }

      // If authenticated and on auth/onboarding screens, redirect to products
      if (isAuthenticated && 
          (currentPath.startsWith('/auth') || currentPath == '/onboarding')) {
        return '/products';
      }

      // If on login/register screen and not authenticated, stay there (don't redirect to onboarding)
      if (!isAuthenticated && 
          (currentPath.startsWith('/auth/login') || currentPath.startsWith('/auth/register'))) {
        return null;
      }

      return null;
    },
    routes: [
      // Splash Route
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Onboarding Route
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),

      // Auth Routes
      GoRoute(
        path: '/auth/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/auth/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // Main App Routes
      GoRoute(
        path: '/products',
        name: 'products',
        builder: (context, state) => const ProductListingScreen(),
        routes: [
          GoRoute(
            path: '/detail/:id',
            name: 'product-detail',
            builder: (context, state) {
              final productId = int.parse(state.pathParameters['id']!);
              return ProductDetailScreen(productId: productId);
            },
          ),
        ],
      ),

      GoRoute(
        path: '/favorites',
        name: 'favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),

      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
