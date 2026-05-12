import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/session_model.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/providers/session_provider.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/session_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeSessionsList extends ConsumerWidget {
  const HomeSessionsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appTextTheme = Theme.of(context).textTheme;
    final sessionAsync = ref.watch(sessionProvider);

    DateTime now = DateTime.now();
    String formattedDate = DateFormat('dd MMM yyyy').format(now);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formattedDate,
                style: appTextTheme.labelLarge?.copyWith(
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () {
                  ref.read(sessionProvider.notifier).refreshSessions();
                },
                icon: Icon(
                  PhosphorIcons.arrowClockwise(PhosphorIconsStyle.bold),
                  size: 18,
                  color: AppColors.hightlight,
                ),
                constraints: const BoxConstraints(),
                padding: EdgeInsets.zero,
                tooltip: "Refresh Live Data",
              ),
            ],
          ),
        ),

        sessionAsync.when(
          data: (state) {
            if (state.sessions.isEmpty) {
              return Center(
                child: EmptyStateWidget(
                  icon: PhosphorIcons.cube(),
                  title: "no_session_title".tr(),
                  description: "no_session_des".tr(),
                ),
              );
            }

            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.sessions.length,
              itemBuilder: (context, index) {
                final session = state.sessions[index];
                return SessionCard(data: session);
              },
            );
          },
          loading: () => Skeletonizer(
            enabled: true,
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 2,
              itemBuilder: (context, index) {
                return SessionCard(data: _getDummySession());
              },
            ),
          ),
          error: (err, stack) => Center(
            child: EmptyStateWidget(
              icon: PhosphorIcons.cube(),
              title: "no_session_title".tr(),
              description: "no_session_des".tr(),
            ),
          ),
        ),
      ],
    );
  }

  SessionModel _getDummySession() {
    return SessionModel(
      betTime: "12:00:00",
      betTimeStr: "12:01 PM",
      betDate: "2026-05-12",
      closTime: "12:01 PM",
      nextSessionDate: "2026-05-12",
      status: SessionStatus.closed,
      luckyNumber: "00",
      set: "1234.56",
      value: "12345.67",
      modern: "Modern",
      internet: "Internet",
    );
  }
}
