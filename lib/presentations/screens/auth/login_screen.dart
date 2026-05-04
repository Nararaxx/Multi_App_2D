import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/app_checkbox.dart';
import 'package:base_2d3d_kit/presentations/widgets/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/brand_logo_circle.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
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

  // get the data from local storage and set to the text field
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

    // stroe the email and password to local storage if remember me is checked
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
                Text(
                  "အကောင့်ဝင် စာရင်းသွင်းမည်",
                  style: appTextTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  "အကောင့်ဝင်ရန်အတွက် အချက်အလက်များကို ဖြည့်သွင်းပါ။",
                  style: appTextTheme.labelSmall,
                ),
                const SizedBox(height: 24),

                // Email Field
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: AppTextField(
                    label: "အီးမေးလ်",
                    hint: "johndoe@example.com",
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "အီးမေးလ်ဖြည့်သွင်းပေးပါ";
                      }

                      if (!RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      ).hasMatch(value)) {
                        return "အီးမေးလ်ပုံစံ မှားယွင်းနေပါသည်။";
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
                    label: "စကားဝှက်",
                    hint: "••••••••",
                    isPassword: true,
                    controller: _passwordController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "စကားဝှက်ဖြည့်သွင်းပေးပါ";
                      }

                      if (value.length < 6) {
                        return "စကားဝှက်အနည်းဆုံး ၆ လုံးရှိရပါမည်";
                      }

                      return null;
                    },
                  ),
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    AppCheckbox(
                      label: "မှတ်ထားမည်",
                      value: _isRememberMe,
                      onChanged: (val) => setState(() => _isRememberMe = val!),
                      textStyle: appTextTheme.labelSmall,
                    ),

                    const Spacer(),

                    AppButton(
                      text: "စကားဝှက်မေ့သွားပါသလား?",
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
                    text: "အကောင့်ဝင်ရန်",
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
                    text: "ဧည့်သည်အဖြစ် ဆက်လက်အသုံးပြုမည်",
                    onPressed: () => context.push("/home"),
                    variant: AppButtonVariant.outlined,
                    backgroundColor: AppColors.primary,
                    width: double.infinity,
                    borderColor: Colors.black.withValues(alpha: .2),
                  ),
                ),

                const SizedBox(height: 32),

                // Register Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "အကောင့်မရှိသေးဘူးလား? ",
                      style: appTextTheme.labelSmall,
                    ),
                    GestureDetector(
                      onTap: () => context.push("/register"),
                      child: Text(
                        "စာရင်းသွင်းရန်",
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
