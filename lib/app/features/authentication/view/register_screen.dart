import  'package:flutter/material.dart';
import  'package:go_router/go_router.dart';
import  'package:flutter_riverpod/flutter_riverpod.dart';
import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/utils/size_utils.dart';
import  '../../../core/utils/app_translation.dart';
import  '../viewmodel/auth_view_model.dart';
import  '../../../core/ui_components/primary_form_field.dart';
import  '../../../core/ui_components/buttons/auth_button.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      await ref.read(AuthViewModel.provider.notifier).register(
        _emailController.text.trim(),
        _passwordController.text,
        _nameController.text.trim(),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(AuthViewModel.provider);

    // Listen to auth state changes
    ref.listen(AuthViewModel.provider, (previous, next) {
      if (next.error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error!),
            backgroundColor: AppColors.error,
          ),
        );
        // Clear error by refreshing the state
        ref.refresh(AuthViewModel.provider);
      }
      // Let the router handle navigation to products when authenticated
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(AppTranslation.registerButton),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/auth/login'),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.largePadding),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppConstants.largePadding),
                
                // Logo/Title
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: AppGradients.secondary,
                    borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                  ),
                  child: const Icon(
                    Icons.person_add,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                
                const SizedBox(height: AppConstants.largePadding * 2),
                
                // Welcome Text
                Text(
                  AppTranslation.registerButton,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: AppConstants.smallPadding),
                
                Text(
                  AppTranslation.register,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textSecondaryLight,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: AppConstants.largePadding * 2),
                
                // Name Field
                AuthFormField(
                  controller: _nameController,
                  label: AppTranslation.fullName,
                  hint: AppTranslation.fullName,
                  keyboardType: TextInputType.name,
                  prefixIcon: Icons.person_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppTranslation.nameRequired;
                    }
                    if (value.length > AppConstants.maxNameLength) {
                      return AppTranslation.tooLong;
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: AppConstants.defaultPadding),
                
                // Email Field
                AuthFormField(
                  controller: _emailController,
                  label: AppTranslation.email,
                  hint: AppTranslation.email,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.email_outlined,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppTranslation.emailRequired;
                    }
                    if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                      return AppTranslation.invalidEmail;
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: AppConstants.defaultPadding),
                
                // Password Field
                AuthFormField(
                  controller: _passwordController,
                  label: AppTranslation.password,
                  hint: AppTranslation.password,
                  obscureText: _obscurePassword,
                  prefixIcon: Icons.lock_outlined,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppTranslation.passwordRequired;
                    }
                    if (value.length < AppConstants.minPasswordLength) {
                      return AppTranslation.passwordTooShort;
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: AppConstants.defaultPadding),
                
                // Confirm Password Field
                AuthFormField(
                  controller: _confirmPasswordController,
                  label: AppTranslation.confirmPassword,
                  hint: AppTranslation.confirmPassword,
                  obscureText: _obscureConfirmPassword,
                  prefixIcon: Icons.lock_outlined,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscureConfirmPassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscureConfirmPassword = !_obscureConfirmPassword;
                      });
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return AppTranslation.passwordRequired;
                    }
                    if (value != _passwordController.text) {
                      return AppTranslation.passwordMismatch;
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: AppConstants.largePadding),
                
                // Register Button
                AuthButton(
                  text: AppTranslation.registerButton,
                  isLoading: authState.isLoading,
                  onPressed: _register,
                ),
                
                const SizedBox(height: AppConstants.largePadding),
                
                // Divider
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
                      child: Text(
                        AppTranslation.or,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textTertiaryLight,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                
                const SizedBox(height: AppConstants.largePadding),
                
                // Login Button
                OutlinedButton(
                  onPressed: () {
                    context.go('/auth/login');
                  },
                  child: Text(AppTranslation.alreadyHaveAccount),
                ),
                
                const SizedBox(height: AppConstants.largePadding),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
