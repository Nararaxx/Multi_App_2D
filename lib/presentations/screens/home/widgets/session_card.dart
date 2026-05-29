import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/session_model.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/confirm_dialog.dart';
import 'package:base_2d3d_kit/providers/active_session_provider.dart';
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
    final textTheme = Theme.of(context).textTheme;
    final bool isOpen = data.status == SessionStatus.open;
    final poppins = GoogleFonts.poppins().fontFamily;

    final isSkeleton = Skeletonizer.maybeOf(context)?.enabled ?? false;

    final bool isTW = data.betTime == "TWELVE_ZERO_SIX";

    final bgGradient = isTW
        ? LinearGradient(
            colors: [
              Color(0xFFED70D2).withValues(alpha: .8),
              Color(0xFFC9C9C9).withValues(alpha: .5),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          )
        : LinearGradient(
            colors: [
              Color(0xFF57AEE4).withValues(alpha: .8),
              Color(0xFFDCE2E6).withValues(alpha: .5),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          );

    void navigateToPlay(BuildContext context) {
      ref
          .read(activeSessionProvider.notifier)
          .updateActiveSession(
            betDate: data.betDate,
            betTime: data.betTime,
            nextSessionDate: data.nextSessionDate,
            status: data.status,
            closTime: data.closTime,
          );
      final String route = (data.betTime != "THREE_D")
          ? '/play-2d'
          : '/play-3d';
      context.push(route);
    }

    void handleTap(BuildContext context, WidgetRef ref, bool isOpen) {
      final authState = ref.read(authProvider);

      if (authState.value?.status != AuthStatus.authenticated) {
        showDialog(
          context: context,
          builder: (context) => ConfirmDialog(
            title: "req_login_place_bet_title".tr(),
            message: "req_login_place_bet_des".tr(),
            confirmText: "con_btn".tr(),
            cancelText: "can_btn".tr(),
            confirmColor: AppColors.primary,
            onConfirm: () => context.go('/login'),
          ),
        );
        return;
      }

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
              context.pop();
              navigateToPlay(context);
            },
          ),
        );
      } else {
        navigateToPlay(context);
      }
    }

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
      decoration: BoxDecoration(
        gradient: bgGradient,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  PhosphorIcons.clock(PhosphorIconsStyle.fill),
                  color: Colors.white,
                  size: 14,
                ),
                const SizedBox(width: 6),
                Text(
                  data.betTimeStr,
                  style: textTheme.labelSmall?.copyWith(
                    fontFamily: poppins,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                if (!isOpen && !isSkeleton)
                  Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Text(
                      "Closed",
                      style: textTheme.labelSmall?.copyWith(
                        fontFamily: poppins,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFFC62828),
                      ),
                    ),
                  ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      data.luckyNumber ?? "--",
                      style: textTheme.headlineLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 32),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (data.betTimeStr == "3D")
                          Text(
                            "3D",
                            style: textTheme.bodySmall?.copyWith(
                              fontFamily: poppins,
                              color: Colors.white70,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        _buildDataRow("SET", data.set, textTheme, poppins),
                        const SizedBox(height: 4),
                        _buildDataRow("VAL", data.value, textTheme, poppins),
                        if (!isSkeleton) ...[
                          _buildDataRow(
                            "Modern",
                            data.modern,
                            textTheme,
                            poppins,
                          ),
                          _buildDataRow(
                            "Internet",
                            data.internet,
                            textTheme,
                            poppins,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 30,
                  width: 90,
                  child: AppButton(
                    text: "place_bet".tr(),
                    onPressed: () => handleTap(context, ref, isOpen),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataRow(
    String label,
    String? value,
    TextTheme textTheme,
    String? fontFamily,
  ) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();
    final style = textTheme.bodySmall?.copyWith(
      fontFamily: fontFamily,
      color: Colors.white70,
    );

    return Row(
      children: [
        Text(label, style: style, maxLines: 1, overflow: TextOverflow.ellipsis),
        const SizedBox(width: 12),
        Text(
          value,
          style: style?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }
}
