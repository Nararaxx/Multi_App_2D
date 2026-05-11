import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/auth/unauthenticate_screen.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class Transaction {
  final IconData icon;
  final String title;
  final int transactionId;
  final double amount;
  final String date;

  Transaction({
    required this.icon,
    required this.title,
    required this.transactionId,
    required this.amount,
    required this.date,
  });
}

final List<Transaction> dummyTransactions = [
  Transaction(
    icon: Icons.add_circle_outline,
    title: "ငွေသွင်း",
    transactionId: 4920,
    amount: 30000.0,
    date: "10 Apr 2026",
  ),
  Transaction(
    icon: Icons.remove_circle_outline,
    title: "ငွေထုတ်",
    transactionId: 4920,
    amount: 30000.0,
    date: "10 Apr 2026",
  ),
  Transaction(
    icon: Icons.remove_circle_outline,
    title: "ငွေထုတ်",
    transactionId: 4920,
    amount: 30000.0,
    date: "10 Apr 2026",
  ),
  Transaction(
    icon: Icons.add_circle_outline,
    title: "ငွေသွင်း",
    transactionId: 4920,
    amount: 30000.0,
    date: "10 Apr 2026",
  ),
];

class TransactionsScreen extends ConsumerWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

     if (authState.value?.status != AuthStatus.authenticated) {
      return UnauthenticatedScreen(
        title: "auth_req_transactions_page",
        message: "auth_req_transactions_page_des",
        appbarTitle: "trans".tr(),
        onBackPress: () => context.pop(),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: MyAppbar(
        title: "trans".tr(),
        onBackPress: () => context.pop(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemCount: dummyTransactions.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  return TransactionItemWidget(
                    transaction: dummyTransactions[index],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TransactionItemWidget extends StatelessWidget {
  final Transaction transaction;

  const TransactionItemWidget({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bool isCashOut = transaction.title == "ငွေထုတ်";

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Center(
              child: Transform.flip(
                flipX: isCashOut,
                child: Icon(
                  PhosphorIcons.handCoins(PhosphorIconsStyle.regular),
                  size: 28,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      "Transaction ID",
                      style: textTheme.bodySmall?.copyWith(
                        color: Colors.black.withValues(alpha: .6),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Flexible(
                      child: Text(
                        " : ${transaction.transactionId}",
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // 3. Right Content (Amount and Date)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                transaction.amount.toInt().toString(),
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(height: 8),
              Text(
                transaction.date,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black.withValues(alpha: .5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
