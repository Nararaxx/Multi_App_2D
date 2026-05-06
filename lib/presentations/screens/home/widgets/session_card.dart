import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/home_session_model.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class SessionCard extends ConsumerWidget {
  final HomeSessionModel data;

  const SessionCard({super.key, required this.data});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = context.locale;
    final authState = ref.watch(authProvider);
    final textTheme = Theme.of(context).textTheme;

    void handleTap() {
      if (authState.value?.status == AuthStatus.authenticated) {
        debugPrint("Logged in, proceeding...");
      } else {
        showDialog(
          context: context,
          builder: (context) => ConfirmDialog(
            title: "req_login_place_bet_title".tr(),
            message: "req_login_place_bet_des".tr(),
            confirmText: "con_btn".tr(),
            cancelText: "can_btn".tr(),
            confirmColor: AppColors.primary,
            onConfirm: () {
              context.go('/login');
            },
          ),
        );
      }
    }

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.primary.withValues(alpha: .2)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(PhosphorIcons.clock(), size: 18, color: AppColors.primary),
                const SizedBox(width: 4),
                Text(
                  data.closTime,
                  style: textTheme.labelSmall?.copyWith(
                    fontFamily: GoogleFonts.poppins().fontFamily,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Spacer(),
                if (data.status != "OPEN")
                  Text(
                    data.status,
                    style: textTheme.bodySmall?.copyWith(
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      fontWeight: FontWeight.w500,
                      color: AppColors.error,
                    ),
                  ),
              ],
            ),
            SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      data.luckyNumber,
                      style: textTheme.displaySmall?.copyWith(
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (data.set != null && data.set!.isNotEmpty)
                          Row(
                            children: [
                              Text(
                                "SET",
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                              SizedBox(width: 24),
                              Text(
                                data.set!,
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                            ],
                          ),
                        SizedBox(height: 4),
                        if (data.value != null && data.value!.isNotEmpty)
                          Row(
                            children: [
                              Text(
                                "VAL",
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                              SizedBox(width: 24),
                              Text(
                                data.value!,
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                            ],
                          ),
                        if (data.modern != null && data.modern!.isNotEmpty)
                          Row(
                            children: [
                              Text(
                                "Modern",
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                              SizedBox(width: 24),
                              Text(
                                data.modern!,
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                            ],
                          ),
                        if (data.internet != null && data.internet!.isNotEmpty)
                          Row(
                            children: [
                              Text(
                                "Internet",
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                              SizedBox(width: 24),
                              Text(
                                data.internet!,
                                style: textTheme.bodySmall?.copyWith(
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 32,
                  width: locale.languageCode == "en" ? 110 : 95,
                  child: AppButton(
                    text: "place_bet".tr(),
                    onPressed: handleTap,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
