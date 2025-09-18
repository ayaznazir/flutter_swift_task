import  'package:json_annotation/json_annotation.dart';
import  'package:equatable/equatable.dart';

part 'device_info_model.g.dart';

@JsonSerializable()
class DeviceInfoModel extends Equatable {
  final String deviceModel;
  final String? iosVersion;
  final String? androidVersion;
  final String deviceName;
  final String systemName;
  final String systemVersion;
  final String? identifierForVendor;
  final String? manufacturer;
  final String? brand;
  final String? product;
  final int? sdkVersion;

  const DeviceInfoModel({
    required this.deviceModel,
    this.iosVersion,
    this.androidVersion,
    required this.deviceName,
    required this.systemName,
    required this.systemVersion,
    this.identifierForVendor,
    this.manufacturer,
    this.brand,
    this.product,
    this.sdkVersion,
  });

  factory DeviceInfoModel.fromJson(Map<String, dynamic> json) =>
      _$DeviceInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeviceInfoModelToJson(this);

  String get displayInfo {
    if (systemName.toLowerCase() == 'ios') {
      return '$deviceModel ($iosVersion)';
    } else {
      return '$deviceModel ($androidVersion)';
    }
  }

  String get platformInfo {
    if (systemName.toLowerCase() == 'ios') {
      return 'iOS $iosVersion';
    } else {
      return 'Android $androidVersion (SDK $sdkVersion)';
    }
  }

  String get deviceDetails {
    if (systemName.toLowerCase() == 'ios') {
      return 'Device: $deviceName\nModel: $deviceModel';
    } else {
      return 'Device: $deviceName\nModel: $deviceModel\nManufacturer: $manufacturer\nBrand: $brand';
    }
  }

  @override
  List<Object?> get props => [
        deviceModel,
        iosVersion,
        androidVersion,
        deviceName,
        systemName,
        systemVersion,
        identifierForVendor,
        manufacturer,
        brand,
        product,
        sdkVersion,
      ];
}
