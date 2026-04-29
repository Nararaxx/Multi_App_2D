import 'dart:io';
import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/screens/settings/widgets/student_id_card.dart';
import 'package:billion_mobile/presentations/widgets/confirm_dialog.dart';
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;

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
              context.push("/login");
            }
          },
        ),
      );
    }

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
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 48),
            child: Column(
              children: [
                // --- Profile Image ---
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
                            decoration: BoxDecoration(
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

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildBadge(
                      "STUDENT",
                      Colors.blue.withValues(alpha: .1),
                      Colors.blue,
                    ),
                    const SizedBox(width: 12),
                    _buildBadge(
                      "ACTIVE",
                      AppColors.success.withAlpha(20),
                      AppColors.success,
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // --- Digital Student ID (Expandable) ---
                Material(
                  color: Colors.transparent,
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.withValues(alpha: 0.2),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => setState(() => _isExpanded = !_isExpanded),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: ListTile(
                              enabled: true,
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
                              title: Text(
                                "Digital Student ID",
                                style: textTheme.headlineSmall,
                              ),
                              trailing: AnimatedRotation(
                                duration: const Duration(milliseconds: 300),
                                turns: _isExpanded
                                    ? 0.25
                                    : 0, // Rotates the caret smoothly
                                child: Icon(
                                  PhosphorIcons.caretRight(),
                                  size: 18,
                                  color: AppColors.textSecondary.withValues(
                                    alpha: .7,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // This creates the smooth height and fade transition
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
                            sizeCurve: Curves.easeInOut,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
                _buildMenuTile(
                  context,
                  icon: PhosphorIcons.certificate(),
                  title: "My Certificate",
                  onTap: ()=> context.push("/certificates"),
                ),
                const SizedBox(height: 12),

                _buildMenuTile(
                  context,
                  icon: PhosphorIcons.gear(),
                  title: "Account Settings",
                  onTap: ()=> context.push("/account-setting"),
                ),
                const SizedBox(height: 32),

                // --- Logout ---
                GestureDetector(
                  onTap: showLogoutDialog,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.error.withValues(alpha: .05),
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

  Widget _buildMenuTile(
    BuildContext context, {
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
            Icon(
              PhosphorIcons.caretRight(),
              color: AppColors.textSecondary.withValues(alpha: .7),
              size: 18,
            ),
          ],
        ),
      ),
    );
  }
}
