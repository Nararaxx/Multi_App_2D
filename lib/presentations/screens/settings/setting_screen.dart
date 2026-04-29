import 'dart:io';
import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/screens/settings/widgets/student_id_card.dart';
import 'package:billion_mobile/presentations/widgets/confirm_dialog.dart';
import 'package:billion_mobile/presentations/widgets/app_button.dart'; // AppButton import
import 'package:billion_mobile/providers/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class SettingScreen extends ConsumerStatefulWidget {
  const SettingScreen({super.key});

  @override
  ConsumerState<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends ConsumerState<SettingScreen> {
  File? _image;
  final ImagePicker _picker = ImagePicker();
  bool _isExpanded = false;

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }

  void showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => ConfirmDialog(
        title: "Logout",
        message: "Are you sure you want to log out of your account?",
        confirmText: "Logout",
        confirmColor: AppColors.error,
        icon: PhosphorIcons.exclamationMark(PhosphorIconsStyle.bold),
        onConfirm: () async {
          await ref.read(authProvider.notifier).logout();
          if (context.mounted) {
            Navigator.pop(context);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return authState.when(
      data: (auth) {
        if (auth.status != AuthStatus.unauthenticated) {
          return _buildGuestUI();
        }
        return _buildProfileUI();
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, s) => Scaffold(body: Center(child: Text("Error: $e"))),
    );
  }

  // --- Login မဝင်ရသေးသော User များအတွက် UI ---
  Widget _buildGuestUI() {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              PhosphorIcons.userCirclePlus(PhosphorIconsStyle.light),
              size: 100,
              color: AppColors.primary.withValues(alpha: 0.2),
            ),
            const SizedBox(height: 24),
            Text(
              "Sign in Required",
              style: textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "Please sign in to access your profile, certificates, and student ID card.",
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 40),
            AppButton(
              text: "Sign In",
              width: double.infinity,
              onPressed: () => context.push("/login"),
            ),
          ],
        ),
      ),
    );
  }

  // --- Login ဝင်ထားသော User များအတွက် Profile UI ---
  Widget _buildProfileUI() {
    final textTheme = Theme.of(context).textTheme;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final router = GoRouter.of(context);
        if (router.canPop()) {
          router.pop();
        } else {
          context.go("/home");
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48),
            child: Column(
              children: [
                // Profile Image Section
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: const Color(0xFFE0E7FF),
                        backgroundImage: _image != null
                            ? FileImage(_image!)
                            : null,
                        child: _image == null
                            ? Text(
                                "AK",
                                style: textTheme.titleLarge?.copyWith(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: _pickImage,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: AppColors.cardBg,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 4),
                              ],
                            ),
                            child: Icon(
                              PhosphorIcons.camera(),
                              size: 18,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text("Aung Kyaw", style: textTheme.headlineMedium),
                Text("aung@example.com", style: textTheme.bodyMedium),
                const SizedBox(height: 24),

                // Badges
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildBadge(
                      "STUDENT",
                      Colors.blue.withValues(alpha: 0.1),
                      Colors.blue,
                    ),
                    const SizedBox(width: 12),
                    _buildBadge(
                      "ACTIVE",
                      AppColors.success.withValues(alpha: 0.1),
                      AppColors.success,
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Digital Student ID
                _buildExpandableIDCard(textTheme),

                const SizedBox(height: 12),
                _buildMenuTile(
                  icon: PhosphorIcons.certificate(),
                  title: "My Certificate",
                  onTap: () => context.push("/certificates"),
                ),
                const SizedBox(height: 12),
                _buildMenuTile(
                  icon: PhosphorIcons.gear(),
                  title: "Account Settings",
                  onTap: () => context.push("/account-setting"),
                ),
                const SizedBox(height: 32),

                // Logout Button
                GestureDetector(
                  onTap: showLogoutDialog,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(PhosphorIcons.signOut(), color: AppColors.error),
                        const SizedBox(width: 16),
                        Text(
                          "Logout",
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.error,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExpandableIDCard(TextTheme textTheme) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => setState(() => _isExpanded = !_isExpanded),
        child: Column(
          children: [
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  PhosphorIcons.creditCard(),
                  color: const Color(0xFF475569),
                ),
              ),
              title: Text("Digital Student ID", style: textTheme.headlineSmall),
              trailing: AnimatedRotation(
                duration: const Duration(milliseconds: 300),
                turns: _isExpanded ? 0.25 : 0,
                child: Icon(PhosphorIcons.caretRight(), size: 18),
              ),
            ),
            AnimatedCrossFade(
              firstChild: const SizedBox(width: double.infinity),
              secondChild: StudentIDCard(
                userImage: _image,
                userName: "Aung Kyaw",
                studentId: "ZJA-2024-0001",
                level: "N5 Basic",
              ),
              crossFadeState: _isExpanded
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 300),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBadge(String text, Color bgColor, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: textColor,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildMenuTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: const Color(0xFF475569)),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            Icon(PhosphorIcons.caretRight(), size: 18),
          ],
        ),
      ),
    );
  }
}
