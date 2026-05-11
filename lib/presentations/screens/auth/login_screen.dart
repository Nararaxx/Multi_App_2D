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
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _isRememberMe = false;

  @override
  void initState() {
    super.initState();
    // Screen စတင်ဖွင့်လှစ်ချိန်မှာ Saved Credentials များကို load လုပ်သည်
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSavedCredentials();
    });
  }

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _loadSavedCredentials() {
    final credentials = LocalStorage.getCredentials();
    if (credentials['identifier'] != null && credentials['password'] != null) {
      setState(() {
        _identifierController.text = credentials['identifier']!;
        _passwordController.text = credentials['password']!;
        _isRememberMe = true;
      });
    }
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final identifier = _identifierController.text.trim();

    if (_isRememberMe) {
      await LocalStorage.saveCredentials(identifier, _passwordController.text);
    } else {
      await LocalStorage.clearCredentials();
    }

    await ref
        .read(authProvider.notifier)
        .login(identifier, _passwordController.text);
  }

  @override
  Widget build(BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;
    final authState = ref.watch(authProvider);

    // အောင်မြင်ခြင်း သို့မဟုတ် အမှားတက်ခြင်းကို နားထောင်ရန်
    ref.listen<AsyncValue<AuthState>>(authProvider, (previous, next) {
      next.whenOrNull(
        data: (state) {
          if (state.status == AuthStatus.authenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("login_success".tr()),
                backgroundColor: AppColors.success,
              ),
            );
            context.go("/home");
          }
        },
        error: (error, stackTrace) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: Colors.redAccent,
            ),
          );
        },
      );
    });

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
                const BrandLogoCircle(),
                const SizedBox(height: 24),
                Text("login.title".tr(), style: appTextTheme.bodyMedium),
                const SizedBox(height: 8),
                Text("login.description".tr(), style: appTextTheme.labelSmall),
                const SizedBox(height: 24),

                // Identifier Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppTextField(
                    label: "username_or_phone".tr(),
                    hint: "09xxxxxxxxx",
                    controller: _identifierController,
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "username_or_phone_req_msg".tr();
                      }
                      if (value.length < 3) {
                        return "identifier_too_short".tr();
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

                // Continue as guest
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppButton(
                    text: "to_use_as_guest".tr(),
                    onPressed: () => context.push("/home"),
                    variant: AppButtonVariant.outlined,
                    width: double.infinity,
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
