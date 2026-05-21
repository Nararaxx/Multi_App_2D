import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/auth/unauthenticate_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/transaction_item_widget.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:base_2d3d_kit/providers/transaction_provider.dart';
import 'package:base_2d3d_kit/models/transaction_model.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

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

    final transactionAsync = ref.watch(transactionProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: MyAppbar(title: "trans".tr(), onBackPress: () => context.pop()),
      body: SafeArea(
        child: transactionAsync.when(
          loading: () => Skeletonizer(
            enabled: true,
            child: ListView.separated(
              padding: const EdgeInsets.all(16.0),
              itemCount: 5,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                return TransactionItemWidget(
                  transaction: TransactionModel(
                    id: index,
                    userId: "Loading",
                    username: "Loading Name",
                    phoneNumber: "09123456789",
                    amount: 50000,
                    paymentName: "KBZ PAY",
                    paymentNumber: "09123456789",
                    paymentAdminName: "Admin",
                    status: "SUCCESS",
                    transactionType: "DEPOSIT",
                    transactionCode: "",
                    accountName: "Loading",
                    accountNumber: "09123456789",
                    createdAt: DateTime.now(),
                    updatedAt: DateTime.now(),
                    createdBy: "Loading",
                    updatedBy: "Loading",
                  ),
                );
              },
            ),
          ),
          error: (error, stack) => Center(
            child: EmptyStateWidget(
              icon: PhosphorIcons.empty(),
              title: "no_transactions".tr(),
              description: "no_transactions_desc".tr(),
            ),
          ),
          data: (state) {
            if (state.transactions.isEmpty) {
              return Center(
                child: EmptyStateWidget(
                  icon: PhosphorIcons.empty(),
                  title: "no_transactions".tr(),
                  description: "no_transactions_desc".tr(),
                ),
              );
            }

            return RefreshIndicator(
              onRefresh: () =>
                  ref.read(transactionProvider.notifier).refreshTransactions(),
              child: ListView.separated(
                padding: const EdgeInsets.all(16.0),
                itemCount: state.transactions.length + (state.hasMore ? 1 : 0),
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 12),
                itemBuilder: (context, index) {
                  if (index == state.transactions.length) {
                    if (state.isLoadingMore) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0),
                        child: Center(
                          child: SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                      );
                    }

                    return AppButton(
                      text: "load_more".tr(),
                      onPressed: () {
                        ref.read(transactionProvider.notifier).fetchNextPage();
                      },
                    );
                  }

                  return TransactionItemWidget(
                    transaction: state.transactions[index],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}