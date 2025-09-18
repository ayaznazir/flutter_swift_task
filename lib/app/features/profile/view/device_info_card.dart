import  'package:flutter/material.dart';

import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/utils/size_utils.dart';
import  '../model/device_info_model.dart';

class DeviceInfoCard extends StatelessWidget {
  final DeviceInfoModel? deviceInfo;
  final bool isLoading;
  final String? error;

  const DeviceInfoCard({
    super.key,
    this.deviceInfo,
    this.isLoading = false,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.phone_iphone,
                  color: AppColors.primary,
                ),
                const SizedBox(width: AppConstants.defaultPadding),
                Text(
                  'Device Information',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: AppConstants.defaultPadding),
            
            if (isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(AppConstants.largePadding),
                  child: CircularProgressIndicator(),
                ),
              )
            else if (error != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.error_outline,
                      color: AppColors.error,
                      size: 32,
                    ),
                    const SizedBox(height: AppConstants.smallPadding),
                    Text(
                      'Failed to load device info',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.error,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: AppConstants.smallPadding),
                    Text(
                      error!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondaryLight,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            else if (deviceInfo != null)
              Column(
                children: [
                  _buildInfoRow(
                    context,
                    'Device Model',
                    deviceInfo!.deviceModel,
                    Icons.phone_android,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  _buildInfoRow(
                    context,
                    deviceInfo!.systemName.toLowerCase() == 'ios' ? 'iOS Version' : 'Android Version',
                    deviceInfo!.systemName.toLowerCase() == 'ios' 
                        ? deviceInfo!.iosVersion ?? 'Unknown'
                        : deviceInfo!.androidVersion ?? 'Unknown',
                    Icons.system_update,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  _buildInfoRow(
                    context,
                    'Device Name',
                    deviceInfo!.deviceName,
                    Icons.label,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  _buildInfoRow(
                    context,
                    'System Name',
                    deviceInfo!.systemName,
                    Icons.computer,
                  ),
                  if (deviceInfo!.systemName.toLowerCase() == 'android') ...[
                    const SizedBox(height: AppConstants.defaultPadding),
                    _buildInfoRow(
                      context,
                      'Manufacturer',
                      deviceInfo!.manufacturer ?? 'Unknown',
                      Icons.business,
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                    _buildInfoRow(
                      context,
                      'Brand',
                      deviceInfo!.brand ?? 'Unknown',
                      Icons.branding_watermark,
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                    _buildInfoRow(
                      context,
                      'SDK Version',
                      deviceInfo!.sdkVersion?.toString() ?? 'Unknown',
                      Icons.code,
                    ),
                  ],
                ],
              )
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                decoration: BoxDecoration(
                  color: AppColors.dividerLight.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                ),
                child: Text(
                  'No device information available',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context, String label, String value, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.textSecondaryLight,
        ),
        const SizedBox(width: AppConstants.defaultPadding),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textTertiaryLight,
                ),
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
