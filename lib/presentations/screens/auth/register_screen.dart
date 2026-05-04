import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/app_checkbox.dart';
import 'package:base_2d3d_kit/presentations/widgets/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/brand_logo_circle.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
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
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 24),
                BrandLogoCircle(),
                const SizedBox(height: 24),
                Text("အကောင့်သစ်ပြုလုပ်မည်", style: appTextTheme.bodyMedium),
                const SizedBox(height: 8),
                Text(
                  "အချက်အလက်များကို ဖြည့်သွင်း၍ အကောင့်သစ်ဖွင့်ပါ။",
                  style: appTextTheme.labelSmall,
                ),
                const SizedBox(height: 24),

                // Fields
                _buildField(
                  label: "အမည်",
                  hint: "အမည်ထည့်ပါ",
                  controller: _nameController,
                ),
                _buildField(
                  label: "အီးမေးလ်",
                  hint: "email@example.com",
                  controller: _emailController,
                  type: TextInputType.emailAddress,
                ),
                _buildField(
                  label: "ဖုန်းနံပါတ်",
                  hint: "09xxxxxxxxx",
                  controller: _phoneController,
                  type: TextInputType.phone,
                ),
                _buildField(
                  label: "စကားဝှက်",
                  hint: "••••••••",
                  isPassword: true,
                  controller: _passwordController,
                ),
                _buildField(
                  label: "စကားဝှက်အတည်ပြုရန်",
                  hint: "••••••••",
                  isPassword: true,
                  controller: _confirmPasswordController,
                  validator: (val) => val != _passwordController.text
                      ? "စကားဝှက်မတူညီပါ"
                      : null,
                ),

                const SizedBox(height: 16),

                // Submit Button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppButton(
                    text: "အကောင့်ဖွင့်မည်",
                    onPressed: authState.isLoading ? null : _handleRegister,
                    isLoading: authState.isLoading,
                    variant: AppButtonVariant.filled,
                    backgroundColor: AppColors.primary,
                  ),
                ),

                const SizedBox(height: 12),
                AppCheckbox(
                  label: "Privacy Policy နှင့် Terms ကို သဘောတူသည်",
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
                      "အကောင့်ရှိပြီးသားလား? ",
                      style: appTextTheme.labelSmall,
                    ),
                    GestureDetector(
                      onTap: () => context.go("/login"),
                      child: Text(
                        "အကောင့်ဝင်ရန်",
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

  Widget _buildField({
    required String label,
    required String hint,
    required TextEditingController controller,
    bool isPassword = false,
    TextInputType type = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
      child: AppTextField(
        label: label,
        hint: hint,
        controller: controller,
        isPassword: isPassword,
        keyboardType: type,
        validator:
            validator ??
            (val) => (val == null || val.isEmpty) ? "$label ထည့်ပါ" : null,
      ),
    );
  }
}
