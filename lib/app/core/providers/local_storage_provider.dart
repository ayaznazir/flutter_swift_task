import  'package:flutter_secure_storage/flutter_secure_storage.dart';
import  'package:shared_preferences/shared_preferences.dart';
import  '../utils/size_utils.dart';

abstract class StorageService {
  Future<void> saveToken(String token);
  Future<String?> getToken();
  Future<void> removeToken();
  
  Future<void> saveUserData(String userData);
  Future<String?> getUserData();
  Future<void> removeUserData();
  
  Future<void> saveThemeMode(String themeMode);
  Future<String?> getThemeMode();
  
  Future<void> saveFavorites(List<int> favorites);
  Future<List<int>> getFavorites();
  
  Future<void> setOnboardingCompleted(bool completed);
  Future<bool> isOnboardingCompleted();
  
  Future<void> clearAll();
}

class StorageServiceImpl implements StorageService {
  static const _secureStorage = FlutterSecureStorage(
    aOptions: AndroidOptions(
      encryptedSharedPreferences: true,
    ),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.first_unlock_this_device,
    ),
  );

  @override
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: AppConstants.userTokenKey, value: token);
  }

  @override
  Future<String?> getToken() async {
    return await _secureStorage.read(key: AppConstants.userTokenKey);
  }

  @override
  Future<void> removeToken() async {
    await _secureStorage.delete(key: AppConstants.userTokenKey);
  }

  @override
  Future<void> saveUserData(String userData) async {
    await _secureStorage.write(key: AppConstants.userDataKey, value: userData);
  }

  @override
  Future<String?> getUserData() async {
    return await _secureStorage.read(key: AppConstants.userDataKey);
  }

  @override
  Future<void> removeUserData() async {
    await _secureStorage.delete(key: AppConstants.userDataKey);
  }

  @override
  Future<void> saveThemeMode(String themeMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(AppConstants.themeKey, themeMode);
  }

  @override
  Future<String?> getThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(AppConstants.themeKey);
  }

  @override
  Future<void> saveFavorites(List<int> favorites) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      AppConstants.favoritesKey,
      favorites.map((id) => id.toString()).toList(),
    );
  }

  @override
  Future<List<int>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(AppConstants.favoritesKey) ?? [];
    return favorites.map((id) => int.parse(id)).toList();
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.onboardingKey, completed);
  }

  @override
  Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(AppConstants.onboardingKey) ?? false;
  }

  @override
  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
