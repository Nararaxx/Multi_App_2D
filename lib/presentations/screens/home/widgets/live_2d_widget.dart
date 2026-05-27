import 'package:base_2d3d_kit/core/theme/app_colors.dart';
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
        return _buildContent(context, data: data, isLoading: false);
      },
      error: (err, stack) {
        return _buildContent(context, isLoading: false, data: null);
      },
      loading: () {
        return _buildContent(context, isLoading: true);
      },
    );
  }

  Widget _buildContent(
    BuildContext context, {
    dynamic data,
    required bool isLoading,
  }) {
    final isTwelveZeroOne = data?.betTime == "TWELVE_ZERO_ONE";

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          _buildInfoCard(
            "12:01 PM",
            isLoading ? "--" : (isTwelveZeroOne ? (data?.twod ?? "--") : "--"),
            isLoading
                ? "000.00"
                : (isTwelveZeroOne ? (data?.set ?? "000.00") : "--"),
            isLoading
                ? "00000"
                : (isTwelveZeroOne ? (data?.value ?? "00000") : "--"),
            context,
            isActive: isLoading ? false : isTwelveZeroOne,
          ),
          const SizedBox(width: 10),
          _buildInfoCard(
            "04:30 PM",
            isLoading ? "--" : (!isTwelveZeroOne ? (data?.twod ?? "--") : "--"),
            isLoading
                ? "000.00"
                : (!isTwelveZeroOne ? (data?.set ?? "000.00") : "--"),
            isLoading
                ? "00000"
                : (!isTwelveZeroOne ? (data?.value ?? "00000") : "--"),
            context,
            isActive: isLoading ? false : !isTwelveZeroOne,
          ),
        ],
      ),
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

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Positioned(
                right: -40,
                top: -40,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withAlpha(20),
                  ),
                ),
              ),
              Positioned(
                right: -10,
                top: 50,
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withAlpha(12),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      time,
                      style: appTextTheme.labelSmall?.copyWith(
                        color: Colors.white.withAlpha(200),
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _buildSmallData("SET", set, context)),
                        Container(
                          height: 20,
                          width: 1,
                          color: Colors.white.withAlpha(75),
                        ),
                        Expanded(
                          child: _buildSmallData("VALUE", value, context),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      twod,
                      style: GoogleFonts.bebasNeue(
                        color: Colors.white,
                        fontSize: 48,
                        letterSpacing: 4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(50),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (isActive) ...[
                            _LiveDot(),
                            const SizedBox(width: 6),
                          ],
                          Text(
                            "LIVE 2D",
                            style: appTextTheme.labelSmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
          color: Colors.white.withAlpha(180),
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
        width: 6,
        height: 6,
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
