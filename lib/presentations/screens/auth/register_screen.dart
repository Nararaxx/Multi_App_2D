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

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isAccepted = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;
    if (!_isAccepted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Terms and Conditions ကို သဘောတူမှသာ အကောင့်ဖွင့်နိုင်မည်။",
          ),
        ),
      );
      return;
    }
    // Register logic here
  }

  @override
  Widget build(BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;
    final authState = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 24),
                BrandLogoCircle(),
                const SizedBox(height: 24),
                Text("register_screen.title".tr(), style: appTextTheme.bodyMedium),
                const SizedBox(height: 8),
                Text(
                  "register_screen.description".tr(),
                  style: appTextTheme.labelSmall,
                ),
                const SizedBox(height: 24),

                AppTextField(
                label: "name".tr(),
                hint: "name_req_msg".tr(),
                controller: _nameController,
                validator: (val) => (val == null || val.isEmpty) ? "name_req_msg".tr() : null,
              ),
              const SizedBox(height: 16),
              
              AppTextField(
                label: "email".tr(),
                hint: "email@example.com",
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (val) => (val == null || val.isEmpty) ? "email_req_msg".tr() : null,
              ),
              const SizedBox(height: 16),

              AppTextField(
                label: "phone".tr(),
                hint: "09xxxxxxxxx",
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                validator: (val) => (val == null || val.isEmpty) ? "phone_req_msg".tr() : null,
              ),
              const SizedBox(height: 16),

              AppTextField(
                label: "password".tr(),
                hint: "••••••••",
                isPassword: true,
                controller: _passwordController,
                validator: (val) => (val == null || val.isEmpty) ? "password_req_msg".tr() : null,
              ),
              const SizedBox(height: 16),

              AppTextField(
                label: "confirm_password".tr(),
                hint: "••••••••",
                isPassword: true,
                controller: _confirmPasswordController,
                validator: (val) => val != _passwordController.text ? "confirm_password_not_same_msg".tr() : null,
              ),

              const SizedBox(height: 24),

                const SizedBox(height: 16),

                // Submit Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppButton(
                    text: "sign_up".tr(),
                    onPressed: authState.isLoading ? null : _handleRegister,
                    isLoading: authState.isLoading,
                    variant: AppButtonVariant.filled,
                    backgroundColor: AppColors.primary,
                  ),
                ),

                const SizedBox(height: 12),
                AppCheckbox(
                  label: "accept_term".tr(),
                  value: _isAccepted,
                  onChanged: (val) => setState(() => _isAccepted = val!),
                  textStyle: appTextTheme.labelSmall,
                ),
                const SizedBox(height: 48),

                // Login Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "have_acc".tr(),
                      style: appTextTheme.labelSmall,
                    ),
                    GestureDetector(
                      onTap: () => context.go("/login"),
                      child: Text(
                        " ${"to_login".tr()}",
                        style: appTextTheme.labelSmall?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
