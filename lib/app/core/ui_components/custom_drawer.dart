import  'package:flutter/material.dart';
import  'package:go_router/go_router.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  '../design_system/app_color_scheme.dart';
import  '../utils/size_utils.dart';
import  '../utils/app_translation.dart';
import  '../../features/authentication/viewmodel/auth_view_model.dart';
import  '../providers/theme_provider.dart';

class CustomDrawer extends ConsumerWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(AuthViewModel.provider);
    final themeState = ref.watch(themeProvider);

    return Drawer(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header with user info
        
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: AppGradients.primary,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Picture
                    const SizedBox(height: AppConstants.largePadding),
                    const SizedBox(height: AppConstants.largePadding),
        
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white.withOpacity(0.2),
                      backgroundImage: authState.data?.profilePicture != null
                          ? NetworkImage(authState.data!.profilePicture!)
                          : null,
                      child: authState.data?.profilePicture == null
                          ? Text(
                              authState.data?.name.isNotEmpty == true
                                  ? authState.data!.name[0].toUpperCase()
                                  : 'U',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          : null,
                    ),
        
                    const SizedBox(height: AppConstants.defaultPadding),
        
                    // User Name
                    Text(
                      authState.data?.name ?? AppTranslation.profile,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
        
                    const SizedBox(height: AppConstants.smallPadding),
        
                    // User Email
                    Text(
                      authState.data?.email ?? AppTranslation.email,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Menu Items
            _buildDrawerItem(
              context: context,
              icon: Icons.home_outlined,
              title: AppTranslation.home,
              onTap: () {
                Navigator.pop(context);
                context.go('/products');
              },
            ),
        
            _buildDrawerItem(
              context: context,
              icon: Icons.person_outline,
              title: AppTranslation.profile,
              onTap: () {
                Navigator.pop(context);
                context.go('/profile');
              },
            ),
        
            _buildDrawerItem(
              context: context,
              icon: Icons.favorite_outline,
              title: AppTranslation.favorites,
              onTap: () {
                Navigator.pop(context);
                context.go('/favorites');
              },
            ),
        
            _buildDrawerItem(
              context: context,
              icon: Icons.shopping_cart_outlined,
              title: AppTranslation.cart,
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to cart screen
              },
            ),
        
            _buildDrawerItem(
              context: context,
              icon: Icons.history,
              title: AppTranslation.orderHistory,
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to order history
              },
            ),
        
            const Divider(),
        
            _buildDrawerItem(
              context: context,
              icon: themeState.isDarkMode ? Icons.light_mode : Icons.dark_mode,
              title: themeState.isDarkMode ? AppTranslation.lightMode : AppTranslation.darkMode,
              onTap: () {
                ref.read(themeProvider.notifier).toggleTheme();
              },
            ),
        
            _buildDrawerItem(
              context: context,
              icon: Icons.settings_outlined,
              title: AppTranslation.settings,
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to settings
              },
            ),
        
            _buildDrawerItem(
              context: context,
              icon: Icons.help_outline,
              title: AppTranslation.help,
              onTap: () {
                Navigator.pop(context);
                // TODO: Navigate to help
              },
            ),
        
            const Divider(),
        
            _buildDrawerItem(
              context: context,
              icon: Icons.logout,
              title: AppTranslation.logout,
              onTap: () async {
                Navigator.pop(context);
                await ref.read(AuthViewModel.provider.notifier).logout();
                if (context.mounted) {
                  context.go('/auth/login');
                }
              },
              textColor: AppColors.error,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color? textColor,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: textColor ?? Theme.of(context).iconTheme.color,
      ),
      title: Text(
        title,
        style: TextStyle(
          color: textColor ?? Theme.of(context).textTheme.bodyLarge?.color,
          fontWeight: FontWeight.w500,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppConstants.defaultPadding,
        vertical: AppConstants.smallPadding,
      ),
    );
  }
}
