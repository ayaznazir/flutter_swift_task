import  'package:flutter/material.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  'package:go_router/go_router.dart';
import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/utils/size_utils.dart';
import  '../../../core/utils/app_translation.dart';
import  '../../../core/providers/theme_provider.dart';
import  '../../../core/ui_components/custom_drawer.dart';
import  '../../authentication/viewmodel/auth_view_model.dart';
import  '../viewmodel/profile_providers.dart';
import  'profile_info_card.dart';
import  'device_info_card.dart';
import  'settings_tile.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(deviceInfoProvider.notifier).loadDeviceInfo();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(AuthViewModel.provider);
    final deviceInfoState = ref.watch(deviceInfoProvider);
    final themeState = ref.watch(themeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslation.profile),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
      ),
      drawer: const CustomDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        child: Column(
          children: [
            // Profile Info Card
            if (authState.data != null)
              ProfileInfoCard(user: authState.data!),
            
            const SizedBox(height: AppConstants.largePadding),
            

            // Device Info Card
            DeviceInfoCard(
              deviceInfo: deviceInfoState.deviceInfo,
              isLoading: deviceInfoState.isLoading,
              error: deviceInfoState.error,
            ),
            
            const SizedBox(height: AppConstants.largePadding),
            
            // Settings Section
            _buildSettingsSection(themeState),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsSection(ThemeState themeState) {
    return Card(
      child: Column(
        children: [
          SettingsTile(
            icon: Icons.palette_outlined,
            title: 'Theme',
            subtitle: themeState.isDarkMode ? 'Dark Mode' : 'Light Mode',
            trailing: Switch(
              value: themeState.isDarkMode,
              onChanged: (value) {
                ref.read(themeProvider.notifier).toggleTheme();
              },
            ),
            onTap: () {
              ref.read(themeProvider.notifier).toggleTheme();
            },
          ),
          
          const Divider(height: 1),
          
          SettingsTile(
            icon: Icons.favorite_outline,
            title: 'Favorites',
            subtitle: 'View your favorite products',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              context.go('/favorites');
            },
          ),
          
          const Divider(height: 1),
          
          SettingsTile(
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            subtitle: 'Manage your notifications',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Navigate to notifications settings
            },
          ),
          
          const Divider(height: 1),
          
          SettingsTile(
            icon: Icons.help_outline,
            title: 'Help & Support',
            subtitle: 'Get help and contact support',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // TODO: Navigate to help screen
            },
          ),
          
          const Divider(height: 1),
          
          SettingsTile(
            icon: Icons.info_outline,
            title: 'About',
            subtitle: 'App version and information',
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              _showAboutDialog();
            },
          ),
        ],
      ),
    );
  }


  void _showAboutDialog() {
    showAboutDialog(
      context: context,
      applicationName: 'Web3 Marketplace',
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          gradient: AppGradients.primary,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
        child: const Icon(
          Icons.shopping_bag,
          color: Colors.white,
          size: 32,
        ),
      ),
      children: [
        const Text(
          'A modern e-commerce mobile app for Web3.0 marketplaces built with Flutter and Swift integration.',
        ),
      ],
    );
  }
}
