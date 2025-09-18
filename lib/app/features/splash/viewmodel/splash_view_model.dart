import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers/providers.dart';
import '../../authentication/viewmodel/auth_view_model.dart';

enum SplashNavigationState {
  onboarding,
  login,
  products,
}

// Simple provider that returns the navigation state without persistence
final splashNavigationProvider = FutureProvider<SplashNavigationState>((ref) async {
  final storageService = ref.watch(storageServiceProvider);
  final authState = ref.watch(AuthViewModel.provider);
  
  // Wait a bit for smooth animation
  await Future.delayed(const Duration(milliseconds: 2000));
  
  // Check if onboarding has been completed
  final isOnboardingCompleted = await storageService.isOnboardingCompleted();
  
  // Check if user is authenticated
  final isAuthenticated = authState.hasData && authState.data != null;
  
  if (!isOnboardingCompleted) {
    // First-time user → Onboarding
    return SplashNavigationState.onboarding;
  } else if (isAuthenticated) {
    // Logged-in user → Product Listing
    return SplashNavigationState.products;
  } else {
    // Returning user but not logged in → Login
    return SplashNavigationState.login;
  }
});

String getNavigationRoute(SplashNavigationState navigationState) {
  switch (navigationState) {
    case SplashNavigationState.onboarding:
      return '/onboarding';
    case SplashNavigationState.login:
      return '/auth/login';
    case SplashNavigationState.products:
      return '/products';
  }
}
