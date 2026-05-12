import 'package:base_2d3d_kit/providers/live_2d_stream_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

class Live2DWidget extends ConsumerWidget {
  const Live2DWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final liveStream = ref.watch(live2dStreamProvider);

    return liveStream.when(
      data: (data) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              _buildInfoCard(
                "12:01 PM",
                data.betTime == "TWELVE_ZERO_ONE" ? data.twod : "--",
                data.betTime == "TWELVE_ZERO_ONE" ? data.set : "--",
                data.betTime == "TWELVE_ZERO_ONE" ? data.value : "--",
                context,
                isActive: data.betTime == "TWELVE_ZERO_ONE",
              ),
              const SizedBox(width: 10),
              _buildInfoCard(
                "04:30 PM",
                data.betTime != "TWELVE_ZERO_ONE" ? data.twod : "--",
                data.betTime != "TWELVE_ZERO_ONE" ? data.set : "--",
                data.betTime != "TWELVE_ZERO_ONE" ? data.value : "--",
                context,
                isActive: data.betTime != "TWELVE_ZERO_ONE",
              ),
            ],
          ),
        );
      },
      error: (err, stack) => Text("Error: $err"),
      loading: () => const CircularProgressIndicator(),
    );
  }

  Widget _buildInfoCard(
    String time,
    String twod,
    String set,
    String value,
    BuildContext context, {
    required bool isActive,
  }) {
    final appTextTheme = Theme.of(context).textTheme;
    bool isMorning = time.contains("12:01");

    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isMorning
                ? [const Color(0xFF6A11CB), const Color(0xFF2575FC)]
                : [
                    const Color(0xFFFF5F6D),
                    const Color.fromARGB(255, 234, 143, 16),
                  ],
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color:
                  (isMorning
                          ? const Color(0xFF2575FC)
                          : const Color(0xFFFF5F6D))
                      .withValues(alpha: 0.4),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              time,
              style: appTextTheme.labelSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _buildSmallData("SET", set, context)),
                Container(
                  height: 20,
                  width: 1,
                  color: Colors.white.withValues(alpha: 0.3),
                ),
                Expanded(child: _buildSmallData("VALUE", value, context)),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              twod,
              style: GoogleFonts.bebasNeue(
                color: Colors.white,
                fontSize: 56,
                letterSpacing: 4,
                shadows: [
                  const Shadow(
                    color: Colors.black26,
                    offset: Offset(2, 4),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (isActive) ...[_LiveDot(), const SizedBox(width: 6)],
                  Text(
                    "LIVE 2D",
                    style: appTextTheme.labelSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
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
}

Widget _buildSmallData(String label, String value, BuildContext context) {
  final textTheme = Theme.of(context).textTheme;
  return Column(
    children: [
      Text(
        label,
        style: textTheme.labelSmall?.copyWith(
          color: Colors.white.withValues(alpha: 0.7),
          fontWeight: FontWeight.w600,
          fontSize: 10,
        ),
      ),
      const SizedBox(height: 2),
      FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          value,
          style: textTheme.labelSmall?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ],
  );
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
        width: 8,
        height: 8,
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
