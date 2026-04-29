import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/widgets/app_button.dart';
import 'package:billion_mobile/presentations/widgets/app_text_field.dart';
import 'package:billion_mobile/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountSettingScreen extends ConsumerStatefulWidget {
  const AccountSettingScreen({super.key});

  @override
  ConsumerState<AccountSettingScreen> createState() =>
      _AccountSettingScreenState();
}

class _AccountSettingScreenState extends ConsumerState<AccountSettingScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController(text: "Aung Kyaw");
  final _emailController = TextEditingController(text: "aung@example.com");
  final _phoneController = TextEditingController(text: "09123456789");

  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    try {
      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Profile updated successfully!")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: ${e.toString()}")));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: MyAppbar(title: "Account Settings"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Align text to start
            children: [
              // --- Title & Description Section ---
              Text(
                "Personal Information",
                style: textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Update your profile details to keep your account information accurate and up to date.",
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.grey[600],
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 32), // Space before form fields
              
              // --- Form Fields ---
              
              // Name Field
              AppTextField(
                label: "Full Name",
                hint: "Enter your name",
                controller: _nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Name cannot be empty";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Email Field
              AppTextField(
                label: "Email Address",
                hint: "example@mail.com",
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  }
                  if (!value.contains('@')) return "Enter a valid email";
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Phone Number Field
              AppTextField(
                label: "Phone Number",
                hint: "09xxxxxxxxx",
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Phone number is required";
                  }
                  if (value.length < 9) return "Enter a valid phone number";
                  return null;
                },
              ),

              const SizedBox(height: 48), // More space before save button

              // Save Button
              AppButton(
                text: "Save Changes",
                onPressed: _updateProfile,
                isLoading: _isSaving,
                width: double.infinity,
                variant: AppButtonVariant.filled,
                backgroundColor: AppColors.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}