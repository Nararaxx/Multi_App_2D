import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/history/widgets/history_card.dart'; // EmptyStateWidget import လိုအပ်ရင် ဖြည့်ပေးပါ
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/providers/threed/threed_order_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HistoryList3D extends ConsumerWidget {
  const HistoryList3D({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderState = ref.watch(threedOrderProvider);

    final orders = orderState.value?.orders ?? [];
    final isLoading = orderState.isLoading;
    final hasError = orderState.hasError;

    final displayOrders = isLoading ? _getDummyOrders() : orders;

    final isMyanmar = Localizations.localeOf(context).languageCode == 'my';

    final translations = {
      'en': {
        'title': 'No History Found',
        'description':
            'You haven\'t placed any 3D bets yet. Your betting history will appear here.',
      },
      'my': {
        'title': 'မှတ်တမ်းမရှိသေးပါ',
        'description':
            'သင်သည် မည်သည့် 3D ထိုးကြေးကိုမျှ မတင်ရသေးပါ။ သင်၏ ထိုးကြေးမှတ်တမ်းများကို ဤနေရာတွင် တွေ့ရမည်ဖြစ်ပါသည်။',
      },
    };

    final currentLang = isMyanmar ? 'my' : 'en';
    final emptyTitle = translations[currentLang]!['title']!;
    final emptyDescription = translations[currentLang]!['description']!;

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: () async {
        ref.invalidate(threedOrderProvider);
        await ref.read(threedOrderProvider.future);
      },
      child: Skeletonizer(
        enabled: isLoading,
        child: displayOrders.isEmpty && !hasError
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.6,
                    child: Center(
                      child: EmptyStateWidget(
                        icon: Icons.history_toggle_off_rounded,
                        title: emptyTitle,
                        description: emptyDescription,
                      ),
                    ),
                  ),
                ],
              )
            : ListView.separated(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                itemCount: displayOrders.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final order = displayOrders[index];
                  final betNumbers =
                      order.bets
                          ?.take(5)
                          .map((b) => b.number ?? "")
                          .join(", ") ??
                      "";

                  return HistoryCard(
                    orderNumber: order.orderNumber ?? "",
                    betNumbers: betNumbers,
                    amount: order.amount?.toString() ?? "0",
                    date: order.betDate ?? "",
                    time: order.betTime ?? "",
                    onTap: isLoading
                        ? null
                        : () => context.push("/history-detail", extra: order),
                  );
                },
              ),
      ),
    );
  }

  List<dynamic> _getDummyOrders() {
    return List.generate(5, (index) => FakeOrder());
  }
}

class FakeOrder {
  final String orderNumber = "ORD-12345678";
  final String betDate = "2026-05-19";
  final String betTime = "04:30 PM";
  final double amount = 5000.0;
  final List<FakeBet> bets = [FakeBet(), FakeBet(), FakeBet()];
}

class FakeBet {
  final String number = "123";
}
