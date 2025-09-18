import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/logic/data_state/result.dart';
import '../../../core/logic/repository/repo_network_helper.dart';
import '../../../core/logic/repository/error.dart';
import '../../../core/providers/server_provider.dart';
import '../model/user_model.dart';

class AuthRepository with RepoNetworkHelper {
  static final provider = Provider<AuthRepository>((ref) {
    return AuthRepository(config: ref.watch(ServerProvider.repoConfigProvider));
  });

  @override
  final RepoNetworkConfig config;

  AuthRepository({
    required this.config,
  });

  // Mock users database (in real app, this would be in a database)
  static final Map<String, Map<String, dynamic>> _mockUsers = {
    'test@example.com': {
      'user': UserModel(
        id: 'user1',
        name: 'Test User',
        email: 'test@example.com',
        profilePicture: 'https://i.pravatar.cc/150?img=1',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      'password': 'password123',
    },
    'admin@example.com': {
      'user': UserModel(
        id: 'user2',
        name: 'Admin User',
        email: 'admin@example.com',
        profilePicture: 'https://i.pravatar.cc/150?img=2',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ),
      'password': 'admin123',
    },
  };

  Future<Result<AuthResponse>> login(LoginRequest request) async {
    try {
      
      // Mock authentication - replace with actual API call
      final userData = _mockUsers[request.email];
      if (userData == null || request.password != userData['password']) {
        return Failure('Invalid email or password');
      }

      final token = _generateMockToken();
      final refreshToken = _generateMockToken();
      
      
      return Success(AuthResponse(
        accessToken: token,
        refreshToken: refreshToken,
        user: userData['user'] as UserModel,
      ));
    } catch (e) {
      return Failure('Login failed: $e');
    }
  }

  Future<Result<AuthResponse>> register(RegisterRequest request) async {
    try {
      
      // Mock registration - replace with actual API call
      final token = _generateMockToken();
      final refreshToken = _generateMockToken();
      
      final newUser = UserModel(
        id: _generateUserId(),
        name: request.name,
        email: request.email,
        profilePicture: 'https://i.pravatar.cc/150?img=${DateTime.now().millisecondsSinceEpoch % 10 + 1}',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      // Add to mock database
      _mockUsers[request.email] = {
        'user': newUser,
        'password': request.password,
      };
      
      
      return Success(AuthResponse(
        accessToken: token,
        refreshToken: refreshToken,
        user: newUser,
      ));
    } catch (e) {
      return Failure('Registration failed: $e');
    }
  }

  Future<Result<UserModel>> getUserProfile(String token) async {
    try {
      
      // Mock user profile - replace with actual API call
      return Success(UserModel(
        id: _generateUserId(),
        name: 'Test User',
        email: 'test@example.com',
        profilePicture: 'https://i.pravatar.cc/150?img=1',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ));
    } catch (e) {
      return Failure('Failed to get user profile: $e');
    }
  }

  Future<Result<UserModel>> updateUserProfile(String token, UserModel user) async {
    try {
      
      // Mock profile update - replace with actual API call
      final updatedUser = user.copyWith(updatedAt: DateTime.now());
      
      // Update in mock database
      final existingData = _mockUsers[user.email];
      if (existingData != null) {
        _mockUsers[user.email] = {
          'user': updatedUser,
          'password': existingData['password'],
        };
      }
      
      return Success(updatedUser);
    } catch (e) {
      return Failure('Failed to update user profile: $e');
    }
  }

  String _generateMockToken() {
    return 'mock_token_${DateTime.now().millisecondsSinceEpoch}';
  }

  String _generateUserId() {
    return 'user_${DateTime.now().millisecondsSinceEpoch}';
  }
}