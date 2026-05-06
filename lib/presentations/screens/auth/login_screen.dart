import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_checkbox.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/brand_logo_circle.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isRememberMe = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _loadSavedCredentials();
    super.dispose();
  }

  void _loadSavedCredentials() {
    final credentials = LocalStorage.getCredentials();
    if (credentials['email'] != null && credentials['password'] != null) {
      setState(() {
        _emailController.text = credentials['email']!;
        _passwordController.text = credentials['password']!;
        _isRememberMe = true;
      });
    }
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    if (_isRememberMe) {
      await LocalStorage.saveCredentials(
        _emailController.text,
        _passwordController.text,
      );
    } else {
      await LocalStorage.clearCredentials();
    }

    try {
      await ref
          .read(authProvider.notifier)
          .login(_emailController.text.trim(), _passwordController.text);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("အကောင့်ဝင်ရန် မအောင်မြင်ပါ: ${e.toString()}"),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 24),
                BrandLogoCircle(),
                const SizedBox(height: 24),
                Text("login.title".tr(), style: appTextTheme.bodyMedium),
                const SizedBox(height: 8),
                Text("login.description".tr(), style: appTextTheme.labelSmall),
                const SizedBox(height: 24),

                // Email Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppTextField(
                    label: "email".tr(),
                    hint: "johndoe@example.com",
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "email_req_msg".tr();
                      }

                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value)) {
                        return "email_inv_msg".tr();
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 16),

                // Password Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppTextField(
                    label: "password".tr(),
                    hint: "••••••••",
                    isPassword: true,
                    controller: _passwordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "password_req_msg".tr();
                      }

                      if (value.length < 6) {
                        return "password_min_msg".tr();
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    AppCheckbox(
                      label: "remember".tr(),
                      value: _isRememberMe,
                      onChanged: (val) => setState(() => _isRememberMe = val!),
                      textStyle: appTextTheme.labelSmall,
                    ),

                    const Spacer(),

                    AppButton(
                      text: "forgot_password".tr(),
                      onPressed: () {},
                      variant: AppButtonVariant.text,
                      backgroundColor: AppColors.primary,
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Sign In Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppButton(
                    text: "to_login".tr(),
                    onPressed: authState.isLoading ? null : _handleLogin,
                    isLoading: authState.isLoading,
                    variant: AppButtonVariant.filled,
                    backgroundColor: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 12),

                // continue as guest
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppButton(
                    text: "to_use_as_guest".tr(),
                    onPressed: () => context.push("/home"),
                    variant: AppButtonVariant.outlined,
                    width: double.infinity,
                    borderColor: Colors.black.withValues(alpha: .2),
                  ),
                ),
                const SizedBox(height: 48),
                // Register Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("no_acc".tr(), style: appTextTheme.labelSmall),
                    GestureDetector(
                      onTap: () => context.push("/register"),
                      child: Text(
                        " ${"register".tr()}",
                        style: appTextTheme.labelSmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
