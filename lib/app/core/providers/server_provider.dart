import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../logic/repository/repo_network_helper.dart';
import 'internet_connection_provider.dart';
import 'request_cache_provider.dart';

class ServerProvider {
  static final repoConfigProvider = Provider<RepoNetworkConfig>((ref) {
    return RepoNetworkConfig(
      url: 'https://api.escuelajs.co/api/v1',
      // url: 'https://fakestoreapi.com/',
      connectionProvider: ref.watch(internetConnectionProvider),
      requestCacheProvider: ref.watch(requestCacheProvider),
    );
  });
}
