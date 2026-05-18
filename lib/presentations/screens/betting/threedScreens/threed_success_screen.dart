import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/render_image.dart';
import 'package:base_2d3d_kit/providers/threed/threed_bet_provider.dart';
import 'package:base_2d3d_kit/providers/threed/threed_place_bet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ThreedSuccessScreen extends ConsumerWidget {
  const ThreedSuccessScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final betList = ref.watch(threedBetProvider);
    final totalAmount = ref.read(threedBetProvider.notifier).totalAmount;

    void goBackHome() {
      ref.read(threedBetProvider.notifier).clearAll();
      ref.read(placeBetProvider.notifier).resetState();
      context.go("/home");
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        ref.read(threedBetProvider.notifier).clearAll();
        context.go("/home");
      },
      child: Scaffold(
        backgroundColor: AppColors.cardBg,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: .1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          const RenderImage(
                            imageUrl: "assets/images/success_check.png",
                            width: 100,
                            height: 100,
                          ),
                          const SizedBox(height: 12),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Text(
                              "lottery_purchase_success".tr(),
                              style: textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Divider(color: Colors.white24),
                          const SizedBox(height: 8),

                          // Direct item list rendering
                          ...betList.map((item) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    item.betNumber,
                                    style: textTheme.bodySmall,
                                  ),
                                  Text(
                                    "${item.betAmount} ${"kyat".tr()}",
                                    style: textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            );
                          }),

                          const SizedBox(height: 8),
                          const Divider(color: Colors.white24, thickness: 1),
                          const SizedBox(height: 8),

                          // Total Amount Row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "total_amount".tr(),
                                style: textTheme.bodyMedium,
                              ),
                              Text(
                                "$totalAmount ${"kyat".tr()}",
                                style: textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 2. Fixed Bottom Area
                const SizedBox(height: 16),
                AppButton(text: "go_back_home".tr(), onPressed: goBackHome),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
