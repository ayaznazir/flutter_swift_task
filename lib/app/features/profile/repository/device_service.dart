import  'dart:io';
import  'package:flutter/services.dart';

import  '../../../core/logic/data_state/result.dart';
import  '../model/device_info_model.dart';


abstract class DeviceService {
  Future<Result<DeviceInfoModel>> getDeviceInfo();
}

class DeviceServiceImpl implements DeviceService {
  static const MethodChannel _channel = MethodChannel('com.task.device_info');

  @override
  Future<Result<DeviceInfoModel>> getDeviceInfo() async {
    try {
      
      final Map<dynamic, dynamic> result = await _channel.invokeMethod('getDeviceInfo');
      
      final deviceInfo = DeviceInfoModel.fromJson(Map<String, dynamic>.from(result));
      return Success(deviceInfo);
    } on PlatformException catch (e) {
      
      // Provide fallback device info if MethodChannel fails
      return _getFallbackDeviceInfo();
    } catch (e) {
      return _getFallbackDeviceInfo();
    }
  }

  Result<DeviceInfoModel> _getFallbackDeviceInfo() {
    final fallbackInfo = DeviceInfoModel(
      deviceModel: Platform.isAndroid ? 'Android Device' : 'iOS Device',
      deviceName: Platform.isAndroid ? 'Android Device' : 'iPhone',
      systemName: Platform.isAndroid ? 'Android' : 'iOS',
      systemVersion: Platform.isAndroid ? 'Unknown' : 'Unknown',
      identifierForVendor: 'fallback-${DateTime.now().millisecondsSinceEpoch}',
      iosVersion: Platform.isIOS ? 'Unknown' : null,
      androidVersion: Platform.isAndroid ? 'Unknown' : null,
      manufacturer: Platform.isAndroid ? 'Unknown' : null,
      brand: Platform.isAndroid ? 'Unknown' : null,
      product: Platform.isAndroid ? 'Unknown' : null,
      sdkVersion: Platform.isAndroid ? 0 : null,
    );
    return Success(fallbackInfo);
  }
}
