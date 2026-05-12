import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/session_model.dart'; // SessionStatus enum ရှိရမယ်
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SessionCard extends ConsumerWidget {
  final SessionModel data;

  const SessionCard({super.key, required this.data});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = context.locale;
    final authState = ref.watch(authProvider);
    final textTheme = Theme.of(context).textTheme;

    final bool isOpen = data.status == SessionStatus.open;

    void handleTap() {
      if (authState.value?.status == AuthStatus.authenticated) {
        if (!isOpen) {
          showDialog(
            context: context,
            builder: (context) => ConfirmDialog(
              title: "for_next_session_warning_title".tr(),
              message: "for_next_session_warning_des".tr(),
              confirmText: "con_btn".tr(),
              cancelText: "can_btn".tr(),
              confirmColor: AppColors.primary,
              onConfirm: () {
                if (data.betTime == "TWELVE_ZERO_ONE" ||
                    data.betTime == "FOUR_THIRTY") {
                  context.push('/play-2d');
                } else {
                  context.push('/play-3d');
                }
              },
            ),
          );
        } else {
          if (data.betTime == "TWELVE_ZERO_ONE" ||
              data.betTime == "FOUR_THIRTY") {
            context.push('/play-2d');
          } else {
            context.push('/play-3d');
          }
        }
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
                const Spacer(),
                if (!isOpen)
                  Text(
                    "CLOSED",
                    style: textTheme.bodySmall?.copyWith(
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      fontWeight: FontWeight.w600,
                      color: AppColors.error,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      data.luckyNumber ?? "--",
                      style: textTheme.displaySmall?.copyWith(
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Skeleton.ignore(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildDataRow("SET", data.set, textTheme),
                          const SizedBox(height: 4),
                          _buildDataRow("VAL", data.value, textTheme),
                          _buildDataRow("Modern", data.modern, textTheme),
                          _buildDataRow("Internet", data.internet, textTheme),
                        ],
                      ),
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

  Widget _buildDataRow(String label, String? value, TextTheme textTheme) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    return Row(
      children: [
        SizedBox(
          width: 50,
          child: Text(
            label,
            style: textTheme.bodySmall?.copyWith(
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
        ),
        Text(
          value,
          style: textTheme.bodySmall?.copyWith(
            fontFamily: GoogleFonts.poppins().fontFamily,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
