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

class GridSessionCard extends ConsumerWidget {
  final SessionModel data;
  final bool isLive;

  const GridSessionCard({super.key, required this.data, this.isLive = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTextTheme = Theme.of(context).textTheme;
    final bool isOpen = data.status == SessionStatus.open;

    final bool isPurpleBg =
        data.betTime == "NINE_THIRTY" || data.betTime == "TWO";

    final bgGradient = isPurpleBg
        ? LinearGradient(
            colors: [
              const Color(0xFF3924C4).withValues(alpha: .6),
              const Color(0xFFC9C9C9).withValues(alpha: .4),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          )
        : LinearGradient(
            colors: [
              const Color(0xFF0789AE).withValues(alpha: .8),
              const Color(0xFFC9C9C9).withValues(alpha: .4),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          );

    final String leftLabel = isPurpleBg ? "Modern" : "SET";
    final String rightLabel = isPurpleBg ? "Internet" : "VAL";

    final String leftValue = isPurpleBg
        ? (data.modern ?? "--")
        : (data.set ?? "--");
    final String rightValue = isPurpleBg
        ? (data.internet ?? "--")
        : (data.value ?? "--");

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

    void handleTap() {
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

      if (!isOpen && !isLive) {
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
      decoration: BoxDecoration(
        gradient: bgGradient,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Stack(
          children: [
            if (isLive) Positioned(top: 18, right: 24, child: _LiveDot()),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Time Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        PhosphorIcons.clock(PhosphorIconsStyle.fill),
                        color: Colors.white,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        data.betTimeStr,
                        style: appTextTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontFamily: GoogleFonts.poppins().fontFamily,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: _buildSubData(leftLabel, leftValue, context),
                      ),
                      Expanded(
                        child: _buildSubData(rightLabel, rightValue, context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Text(
                    data.luckyNumber ?? "--",
                    style: appTextTheme.headlineLarge?.copyWith(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                    ),
                  ),
                  const SizedBox(height: 8),

                  SizedBox(
                    height: 30,
                    child: AppButton(
                      text: "place_bet".tr(),
                      onPressed: handleTap,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSubData(String label, String value, BuildContext context) {
    final appTextTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          label,
          style: appTextTheme.labelSmall?.copyWith(
            color: Colors.white.withValues(alpha: 0.8),
            fontFamily: GoogleFonts.poppins().fontFamily,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 1),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            value,
            style: appTextTheme.labelSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontFamily: GoogleFonts.poppins().fontFamily,
            ),
          ),
        ),
      ],
    );
  }
}

class _LiveDot extends StatefulWidget {
  @override
  State<_LiveDot> createState() => _LiveDotState();
}

class _LiveDotState extends State<_LiveDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: 5,
        height: 5,
        decoration: const BoxDecoration(
          color: Color(0xFF00FF00),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Color(0xFF00FF00), blurRadius: 4, spreadRadius: 1),
          ],
        ),
      ),
    );
  }
}