import 'package:base_2d3d_kit/models/session_model.dart';
import 'package:base_2d3d_kit/presentations/screens/home/widgets/grid_session_card.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/providers/live_2d_stream_provider.dart';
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

  static const List<String> gridSessionKeys = [
    "TWELVE_ZERO_ONE",
    "FOUR_THIRTY",
    "NINE_THIRTY",
    "TWO"
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveStreamAsync = ref.watch(live2dStreamProvider);
    final appTextTheme = Theme.of(context).textTheme;
    final sessionAsync = ref.watch(sessionProvider);

    DateTime now = DateTime.now();
    String formattedDate = DateFormat('dd MMM yyyy').format(now);

    return sessionAsync.when(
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

        final Map<String, SessionModel> sessionMap = {
          for (var s in state.sessions) s.betTime: s
        };

        final liveData = liveStreamAsync.value;
        final String? liveBetTime = liveData?.betTime;

        final gridSessions = gridSessionKeys.map((key) {
          final originalSession = sessionMap[key];
          if (originalSession == null) return null;
          if (liveData != null && key == liveBetTime) {
            return originalSession.copyWith(
              luckyNumber: liveData.twod,
              set: liveData.set,
              value: liveData.value,
            );
          }
          return originalSession;
        }).whereType<SessionModel>().toList();

        final remainingSessions = state.sessions
            .where((s) => !gridSessionKeys.contains(s.betTime))
            .toList();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                formattedDate,
                style: appTextTheme.labelLarge?.copyWith(
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (gridSessions.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Column(
                  children: [
                    if (gridSessions.length >= 2) ...[
                      Row(
                        children: [
                          Expanded(
                            child: GridSessionCard(
                              data: gridSessions[0],
                              isLive: gridSessions[0].betTime == liveBetTime,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: GridSessionCard(
                              data: gridSessions[1],
                              isLive: gridSessions[1].betTime == liveBetTime,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                    ],
                    if (gridSessions.length > 2) ...[
                      Row(
                        children: [
                          Expanded(
                            child: GridSessionCard(
                              data: gridSessions[2],
                              isLive: gridSessions[2].betTime == liveBetTime,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: gridSessions.length > 3
                                ? GridSessionCard(
                                    data: gridSessions[3],
                                    isLive: gridSessions[3].betTime == liveBetTime,
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            const SizedBox(height: 4),
            if (remainingSessions.isNotEmpty)
              Column(
                children: remainingSessions.map((session) {
                  return SessionCard(data: session);
                }).toList(),
              ),
          ],
        );
      },
      loading: () => Skeletonizer(
        enabled: true,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: GridSessionCard(data: _getDummySession())),
                  const SizedBox(width: 10),
                  Expanded(child: GridSessionCard(data: _getDummySession())),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: GridSessionCard(data: _getDummySession())),
                  const SizedBox(width: 10),
                  Expanded(child: GridSessionCard(data: _getDummySession())),
                ],
              ),
            ],
          ),
        ),
      ),
      error: (err, stack) => Center(
        child: EmptyStateWidget(
          icon: PhosphorIcons.cube(),
          title: "no_session_title".tr(),
          description: "no_session_des".tr(),
        ),
      ),
    );
  }

  SessionModel _getDummySession() {
    return SessionModel(
      betTime: "TWELVE_ZERO_ONE",
      betTimeStr: "12:01 PM",
      betDate: "2026-05-12",
      closTime: "00:00 AM",
      nextSessionDate: "2026-05-12",
      status: SessionStatus.open,
      luckyNumber: "60",
      set: "1,464.44",
      value: "1,786.88",
      modern: "1,464.44",
      internet: "1,786.88",
    );
  }
}