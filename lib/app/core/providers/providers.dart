import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/products/repository/product_repository.dart';
import '../../features/authentication/repository/auth_repository.dart';
import '../../features/profile/repository/device_service.dart';
import 'local_storage_provider.dart';

// Repository Providers - Using MVVM structure with RepoNetworkHelper
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ref.watch(ProductRepository.provider);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return ref.watch(AuthRepository.provider);
});



final deviceServiceProvider = Provider<DeviceService>((ref) => DeviceServiceImpl());

final storageServiceProvider = Provider<StorageService>((ref) => StorageServiceImpl());