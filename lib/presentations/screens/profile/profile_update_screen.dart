import 'dart:io';

import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ProfileUpdateScreen extends StatefulWidget {
  const ProfileUpdateScreen({super.key});

  @override
  State<ProfileUpdateScreen> createState() => _ProfileUpdateScreenState();
}

class _ProfileUpdateScreenState extends State<ProfileUpdateScreen> {
  final _formKey = GlobalKey<FormState>();

  final _emailController = TextEditingController();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  File? _pickedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _pickedImage = File(image.path);
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('ပုံရွေးရာတွင် အမှားအယွင်းရှိပါသည်: $e')),
      );
    }
  }

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('အောင်မြင်စွာ ပြင်ဆင်ပြီးပါပြီ')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(title: "update_profile".tr(), onBackPress: () => context.pop()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: .2),
                        width: 1,
                      ),
                    ),
                  ),
                  ClipOval(
                    child: SizedBox(
                      width: 120,
                      height: 120,
                      child: _pickedImage != null
                          ? Image.file(_pickedImage!, fit: BoxFit.cover)
                          : Image.asset(
                              "assets/images/default_avatar.png",
                              fit: BoxFit.cover,
                            ),
                    ),
                  ),
                  // Positioned Phosphor Icon (Camera icon)
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.1),
                              spreadRadius: 1,
                              blurRadius: 3,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Icon(
                          PhosphorIcons.image(),
                          color: AppColors.primary,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // Email / Username Field
              AppTextField(
                label: "email".tr(),
                hint: "example@gmail.com",
                controller: _emailController,
                validator: (value) => (value == null || value.isEmpty)
                    ? "email_req_msg".tr()
                    : null,
              ),
              const SizedBox(height: 16),

              // Old Password
              AppTextField(
                label: "old_password".tr(),
                hint: "**** **** ****",
                isPassword: true,
                controller: _oldPasswordController,
                validator: (value) => (value?.length ?? 0) < 6
                    ? "password_min_msg".tr()
                    : null,
              ),
              const SizedBox(height: 16),

              // New Password
              AppTextField(
                label: "new_password".tr(),
                hint: "**** **** ****",
                isPassword: true,
                controller: _newPasswordController,
                validator: (value) => (value?.length ?? 0) < 6
                    ? "password_min_msg".tr()
                    : null,
              ),
              const SizedBox(height: 16),

              // Confirm Password
              AppTextField(
                label: "confirm_new_password".tr(),
                hint: "**** **** ****",
                isPassword: true,
                controller: _confirmPasswordController,
                validator: (value) {
                  if (value != _newPasswordController.text) {
                    return "confirm_password_not_same_msg".tr();
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: AppButton(text: "update".tr(), onPressed: _submitForm),
      ),
    );
  }
}
