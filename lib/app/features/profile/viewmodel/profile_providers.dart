import  'package:flutter_riverpod/flutter_riverpod.dart';
import  '../../../core/providers/providers.dart';
import  '../model/device_info_model.dart';
import  '../repository/device_service.dart';

// Device Info State
class DeviceInfoState {
  final bool isLoading;
  final DeviceInfoModel? deviceInfo;
  final String? error;

  const DeviceInfoState({
    this.isLoading = false,
    this.deviceInfo,
    this.error,
  });

  DeviceInfoState copyWith({
    bool? isLoading,
    DeviceInfoModel? deviceInfo,
    String? error,
  }) {
    return DeviceInfoState(
      isLoading: isLoading ?? this.isLoading,
      deviceInfo: deviceInfo ?? this.deviceInfo,
      error: error,
    );
  }
}

// Device Info Notifier
class DeviceInfoNotifier extends StateNotifier<DeviceInfoState> {
  final DeviceService _deviceService;

  DeviceInfoNotifier(this._deviceService) : super(const DeviceInfoState());

  Future<void> loadDeviceInfo() async {
    state = state.copyWith(isLoading: true, error: null);

    final result = await _deviceService.getDeviceInfo();

    result.when(
      success: (deviceInfo) {
        state = state.copyWith(
          isLoading: false,
          deviceInfo: deviceInfo,
        );
      },
      failure: (failure) {
        state = state.copyWith(
          isLoading: false,
          error: 'Failed to load device info: $failure',
        );
      },
    );
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

// Device Info Provider
final deviceInfoProvider = StateNotifierProvider<DeviceInfoNotifier, DeviceInfoState>((ref) {
  final deviceService = ref.watch(deviceServiceProvider);
  return DeviceInfoNotifier(deviceService);
});
