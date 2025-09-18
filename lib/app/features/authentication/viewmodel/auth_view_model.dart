import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/logic/data_state/data_state.dart';
import '../../../core/providers/providers.dart';
import '../../../core/providers/local_storage_provider.dart';
import '../model/user_model.dart';
import '../repository/auth_repository.dart';

class AuthViewModel extends StateNotifier<DataState<UserModel?>> {
  static final provider = StateNotifierProvider<AuthViewModel, DataState<UserModel?>>((ref) {
    return AuthViewModel(
      repository: ref.watch(AuthRepository.provider),
      storageService: ref.watch(storageServiceProvider),
    );
  });

  final AuthRepository repository;
  final StorageService storageService;
  bool _isCheckingAuth = false;

  AuthViewModel({
    required this.repository,
    required this.storageService,
  }) : super(DataState.idle()) {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    if (_isCheckingAuth) return; // Prevent concurrent calls
    _isCheckingAuth = true;
    
    try {
      final token = await storageService.getToken();
      if (token != null) {
        final userDataString = await storageService.getUserData();
        if (userDataString != null) {
          final userData = jsonDecode(userDataString) as Map<String, dynamic>;
          final user = UserModel.fromJson(userData);
          if (mounted) state = DataState.onData(user);
        } else {
          if (mounted) state = DataState.idle();
        }
      } else {
        if (mounted) state = DataState.idle();
      }
    } catch (e) {
      if (mounted) state = DataState.onError(e.toString());
    } finally {
      _isCheckingAuth = false;
    }
  }

  Future<void> login(String email, String password) async {
    state = DataState.loading();
    try {
      final request = LoginRequest(email: email, password: password);
      final result = await repository.login(request);
      
      result.when(
        success: (authResponse) async {
          await storageService.saveToken(authResponse.accessToken);
          await storageService.saveUserData(jsonEncode(authResponse.user.toJson()));
          if (mounted) state = DataState.onData(authResponse.user);
        },
        failure: (error) {
          if (mounted) state = DataState.onError(error);
        },
      );
    } catch (e) {
      if (mounted) state = DataState.onError('Login failed: $e');
    }
  }

  Future<void> register(String email, String password, String name) async {
    state = DataState.loading();
    try {
      final request = RegisterRequest(
        email: email,
        password: password,
        name: name,
      );
      final result = await repository.register(request);
      
      result.when(
        success: (authResponse) async {
          await storageService.saveToken(authResponse.accessToken);
          await storageService.saveUserData(jsonEncode(authResponse.user.toJson()));
          if (mounted) state = DataState.onData(authResponse.user);
        },
        failure: (error) {
          if (mounted) state = DataState.onError(error);
        },
      );
    } catch (e) {
      if (mounted) state = DataState.onError('Registration failed: $e');
    }
  }

  Future<void> logout() async {
    try {
      await storageService.removeToken();
      await storageService.removeUserData();
      if (mounted) state = DataState.idle();
    } catch (e) {
    }
  }

  Future<void> updateProfile(UserModel user) async {
    try {
      final token = await storageService.getToken();
      if (token != null) {
        final result = await repository.updateUserProfile(token, user);
        
        result.when(
          success: (updatedUser) async {
            await storageService.saveUserData(jsonEncode(updatedUser.toJson()));
            if (mounted) state = DataState.onData(updatedUser);
          },
          failure: (error) {
            if (mounted) state = DataState.onError(error);
          },
        );
      }
    } catch (e) {
      if (mounted) state = DataState.onError('Profile update failed: $e');
    }
  }

  bool get isAuthenticated => state.hasData && state.data != null;
  UserModel? get currentUser => state.data;
}
