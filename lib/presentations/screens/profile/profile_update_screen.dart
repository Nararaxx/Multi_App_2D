// import 'dart:io';
// import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:phosphor_flutter/phosphor_flutter.dart';

class ProfileUpdateScreen extends ConsumerStatefulWidget {
  const ProfileUpdateScreen({super.key});

  @override
  ConsumerState<ProfileUpdateScreen> createState() =>
      _ProfileUpdateScreenState();
}

class _ProfileUpdateScreenState extends ConsumerState<ProfileUpdateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Use WidgetsBinding to ensure the first frame is ready if needed,
    // or simply read the current provider state.
    final user = ref.read(authProvider).value?.user;

    if (user != null) {
      _usernameController.text = user.username;
      _phoneController.text = user.phoneNumber;
    }
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _phoneController.dispose();
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  // File? _pickedImage;
  // final ImagePicker _picker = ImagePicker();

  // Future<void> _pickImage() async {
  //   try {
  //     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
  //     if (image != null) {
  //       setState(() {
  //         _pickedImage = File(image.path);
  //       });
  //     }
  //   } catch (e) {
  //     if (!mounted) return;
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text('ပုံရွေးရာတွင် အမှားအယွင်းရှိပါသည်: $e')),
  //     );
  //   }
  // }

  void _submitForm() async {
    if (_formKey.currentState?.validate() ?? false) {
      await ref
          .read(authProvider.notifier)
          .updateProfile(
            username: _usernameController.text.trim(),
            phoneNumber: _phoneController.text.trim(),
            oldPassword: _oldPasswordController.text,
            newPassword: _newPasswordController.text,
            confirmPassword: _confirmPasswordController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    ref.listen<AsyncValue<AuthState>>(authProvider, (previous, next) {
      next.whenOrNull(
        data: (state) {
          if (state.status == AuthStatus.authenticated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("profile_update_success".tr()),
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
      appBar: MyAppbar(
        title: "update_profile".tr(),
        onBackPress: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Stack(
              //   alignment: Alignment.center,
              //   children: [
              //     Container(
              //       width: 120,
              //       height: 120,
              //       decoration: BoxDecoration(
              //         shape: BoxShape.circle,
              //         border: Border.all(
              //           color: AppColors.primary.withValues(alpha: .2),
              //           width: 1,
              //         ),
              //       ),
              //     ),
              //     ClipOval(
              //       child: SizedBox(
              //         width: 120,
              //         height: 120,
              //         child: _pickedImage != null
              //             ? Image.file(_pickedImage!, fit: BoxFit.cover)
              //             : Image.asset(
              //                 "assets/images/default_avatar.png",
              //                 fit: BoxFit.cover,
              //               ),
              //       ),
              //     ),
              //     Positioned Phosphor Icon (Camera icon)
              //     Positioned(
              //       bottom: 0,
              //       right: 0,
              //       child: GestureDetector(
              //         onTap: _pickImage,
              //         child: Container(
              //           padding: const EdgeInsets.all(6),
              //           decoration: BoxDecoration(
              //             color: Colors.white,
              //             shape: BoxShape.circle,
              //             boxShadow: [
              //               BoxShadow(
              //                 color: Colors.black.withValues(alpha: 0.1),
              //                 spreadRadius: 1,
              //                 blurRadius: 3,
              //                 offset: const Offset(0, 1),
              //               ),
              //             ],
              //           ),
              //           child: Icon(
              //             PhosphorIcons.image(),
              //             color: AppColors.primary,
              //             size: 18,
              //           ),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              // const SizedBox(height: 30),

              // Email / Username Field
              AppTextField(
                label: "username".tr(),
                hint: "Mg Mg",
                controller: _usernameController,
                validator: (val) => (val == null || val.isEmpty)
                    ? "username_req_msg".tr()
                    : null,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: "phone".tr(),
                hint: "09xxxxxxxxx",
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                validator: (val) =>
                    (val == null || val.isEmpty) ? "phone_req_msg".tr() : null,
              ),
              const SizedBox(height: 16),

              // Old Password
              AppTextField(
                label: "old_password".tr(),
                hint: "**** **** ****",
                isPassword: true,
                controller: _oldPasswordController,
                validator: (value) =>
                    (value?.length ?? 0) < 6 ? "password_min_msg".tr() : null,
              ),
              const SizedBox(height: 16),

              // New Password
              AppTextField(
                label: "new_password".tr(),
                hint: "**** **** ****",
                isPassword: true,
                controller: _newPasswordController,
                validator: (value) =>
                    (value?.length ?? 0) < 6 ? "password_min_msg".tr() : null,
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
        child: AppButton(
          text: "update".tr(),
          onPressed: authState.isLoading ? null : _submitForm,
          isLoading: authState.isLoading,
        ),
      ),
    );
  }
}
