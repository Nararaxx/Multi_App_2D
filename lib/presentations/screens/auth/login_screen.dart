import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/screens/auth/widgets/contact_admin_modal.dart';
import 'package:billion_mobile/presentations/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;

        final router = GoRouter.of(context);

        if (router.canPop()) {
          router.pop();
        } else {
          if (context.mounted) {
            context.go("/home");
          }
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 24),

                Image.asset(
                  'assets/images/cropped_logo.jpeg',
                  width: 150,
                  errorBuilder: (c, e, s) => Icon(
                    Icons.school_rounded,
                    size: 80,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(height: 12),

                // Welcome Text
                Text(
                  "Welcome Back",
                  style: appTextTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  "Sign in to continue your learning",
                  style: appTextTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary.withValues(alpha: .8),
                  ),
                ),

                const SizedBox(height: 50),

                // Input Fields
                _buildInputLabel("EMAIL", context),
                _buildTextField(hint: "johndoe@example.com"),

                const SizedBox(height: 25),

                _buildInputLabel("PASSWORD", context),
                _buildTextField(hint: "••••••••", isPassword: true),
                SizedBox(height: 24),
                AppButton(
                  text: "Sign In",
                  onPressed: () {},
                  variant: AppButtonVariant.filled,
                  backgroundColor: AppColors.primary,
                ),

                const SizedBox(height: 24),

                // Register Link
                // Inside LoginScreen Column
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Don't have an account? ",
                      style: appTextTheme.labelSmall,
                    ),
                    GestureDetector(
                      onTap: () => ContactAdminModal.show(context),
                      child: Text(
                        "Contact Admin",
                        style: appTextTheme.labelSmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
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

  Widget _buildInputLabel(String label, BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 8),
        child: Text(
          label,
          style: appTextTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
            letterSpacing: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required String hint, bool isPassword = false}) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: .5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withValues(alpha: 0.05)),
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey, fontSize: 15),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 18,
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
