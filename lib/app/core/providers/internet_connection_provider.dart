import 'package:flutter_riverpod/flutter_riverpod.dart';

class InternetConnectionProvider {
  bool _isConnected = true;
  
  bool get isConnected => _isConnected;
  
  void setConnectionStatus(bool connected) {
    _isConnected = connected;
  }
}

final internetConnectionProvider = Provider<InternetConnectionProvider>((ref) {
  return InternetConnectionProvider();
});
