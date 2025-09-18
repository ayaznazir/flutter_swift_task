import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../logic/repository/repo_network_helper.dart';

class RequestCacheProvider {
  final Map<String, CachableRequest> _cache = {};
  
  Future<void> cacheGetRequest(CachableRequest request) async {
    _cache[request.path] = request;
  }
  
  Future<void> cacheStoreRequest(CachableRequest request) async {
    _cache[request.path] = request;
  }
  
  Future<CachableRequest?> getCachedGetRequest(String path) async {
    return _cache[path];
  }
}

final requestCacheProvider = Provider<RequestCacheProvider?>((ref) {
  return RequestCacheProvider();
});
