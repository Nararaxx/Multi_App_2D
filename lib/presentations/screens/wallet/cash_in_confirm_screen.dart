import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/payment_method_model.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/providers/payment_account_provider.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_account_card.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_datetime_picker.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/wallet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CashInConfirmScreen extends ConsumerStatefulWidget {
  const CashInConfirmScreen({super.key});

  @override
  ConsumerState<CashInConfirmScreen> createState() =>
      _CashInConfirmScreenState();
}

class _CashInConfirmScreenState extends ConsumerState<CashInConfirmScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController dateController = TextEditingController();
  final TextEditingController transactionIdController = TextEditingController();
  final TextEditingController accountNameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();

  int? selectedAccountId;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final Map<String, dynamic>? data =
          GoRouterState.of(context).extra as Map<String, dynamic>?;
      final PaymentMethodModel? paymentMethod = data?['paymentMethod'];

      if (paymentMethod != null) {
        ref
            .read(paymentAccountProvider.notifier)
            .refreshPaymentMethods(paymentMethod.id.toString());
      }
    });
  }

  @override
  void dispose() {
    dateController.dispose();
    transactionIdController.dispose();
    accountNameController.dispose();
    accountNumberController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final walletStateAsync = ref.watch(walletProvider);
    final isLoading = walletStateAsync is AsyncLoading;
    final textTheme = Theme.of(context).textTheme;
    final Map<String, dynamic>? data =
        GoRouterState.of(context).extra as Map<String, dynamic>?;

    final int amount = data?['amount'] ?? 0;
    final PaymentMethodModel? paymentMethod = data?['paymentMethod'];

    final accountStateAsync = ref.watch(paymentAccountProvider);

    ref.listen(walletProvider, (previous, next) {
      next.whenOrNull(
        data: (walletState) {
          if (walletState.status == WalletActionStatus.success) {
            selectedAccountId = null;
            dateController.text = "";
            transactionIdController.text = "";
            accountNameController.text = "";
            accountNameController.text = "";

            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "transaction_success_pending_approval".tr(),
                  style: textTheme.bodySmall?.copyWith(color: Colors.white),
                ),
                backgroundColor: AppColors.success,
              ),
            );
          }
        },
        error: (error, stack) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(error.toString()),
              backgroundColor: AppColors.error,
            ),
          );
        },
      );
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: MyAppbar(title: "cash_in".tr(), onBackPress: () => context.pop()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              AnnouncementBar(
                message:
                    "ငွေသွင်းငွေထုတ် ဝန်ဆောင်မှုများကို ၂၄ နာရီ ဝန်ဆောင်မှု ပေးနေပါသည်။",
                icon: PhosphorIcons.megaphone(),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "cash_in_confirm_instruction".tr(),
                      style: textTheme.labelMedium?.copyWith(
                        letterSpacing: 0,
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "${"transfer_amt".tr()} : $amount ${"kyat".tr()}",
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    accountStateAsync.when(
                      loading: () => Skeletonizer(
                        enabled: true,
                        child: PaymentAccountCard(
                          accountName: "name",
                          accountNumber: "091234567",
                          imageUrl: paymentMethod?.imgUrl ?? "",
                        ),
                      ),
                      error: (error, stack) => Center(
                        child: EmptyStateWidget(
                          icon: PhosphorIcons.empty(),
                          title: "no_payment_accounts".tr(),
                          description: "no_payment_accounts_desc".tr(),
                        ),
                      ),
                      data: (state) {
                        if (state.paymentAccounts.isEmpty) {
                          return Center(
                            child: EmptyStateWidget(
                              icon: PhosphorIcons.empty(),
                              title: "no_payment_accounts".tr(),
                              description: "no_payment_accounts_desc".tr(),
                            ),
                          );
                        }

                        return Column(
                          children: state.paymentAccounts.map((account) {
                            final isSelected = selectedAccountId == account.id;

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedAccountId = account.id;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: isSelected
                                        ? AppColors.primary
                                        : Colors.transparent,
                                    width: 2,
                                  ),
                                ),
                                child: PaymentAccountCard(
                                  accountName: account.paymentAdminName,
                                  accountNumber: account.paymentNumber,
                                  imageUrl: paymentMethod?.imgUrl ?? "",
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),

                    const SizedBox(height: 12),

                    GestureDetector(
                      onTap: () {
                        AppDateTimePicker.show(
                          context,
                          initialDateTime: DateTime.now(),
                          onDateTimeChanged: (DateTime newDate) {
                            setState(() {
                              dateController.text = DateFormat(
                                'dd/MM/yyyy hh:mm a',
                              ).format(newDate);
                            });
                          },
                        );
                      },
                      child: AbsorbPointer(
                        child: AppTextField(
                          label: "trans_date_time".tr(),
                          hint: "DD/MM/YYYY HH:mm",
                          controller: dateController,
                          validator: (value) => (value == null || value.isEmpty)
                              ? "choose_date_time".tr()
                              : null,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    AppTextField(
                      label: "trans_id".tr(),
                      hint: "latest_char".tr(),
                      controller: transactionIdController,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "enter_trans_id".tr();
                        }
                        if (value.length < 6) {
                          return "min_trans_id".tr();
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    AppTextField(
                      label: "acc_name".tr(),
                      hint: "မောင်မောင်",
                      controller: accountNameController,
                      validator: (value) => (value == null || value.isEmpty)
                          ? "enter_acc_name".tr()
                          : null,
                    ),
                    const SizedBox(height: 16),

                    AppTextField(
                      label: "acc_no".tr(),
                      hint: "**** **** **** ***",
                      controller: accountNumberController,
                      keyboardType: TextInputType.phone,
                      validator: (value) => (value == null || value.isEmpty)
                          ? "enter_acc_no".tr()
                          : null,
                    ),

                    const SizedBox(height: 30),

                    AppButton(
                      isLoading: isLoading,
                      text: "con_btn".tr(),
                      onPressed: isLoading
                          ? null
                          : () {
                              if (selectedAccountId == null) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "please_select_payment_method".tr(),
                                      style: textTheme.bodySmall?.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                    backgroundColor: AppColors.error,
                                  ),
                                );
                                return;
                              }

                              if (_formKey.currentState!.validate()) {
                                ref
                                    .read(walletProvider.notifier)
                                    .executeCashIn(
                                      amount: amount,
                                      paymentAccountId: selectedAccountId!,
                                      transactionDateTime: dateController.text,
                                      transactionId:
                                          transactionIdController.text,
                                      accountName: accountNameController.text,
                                      accountNumber:
                                          accountNumberController.text,
                                    );
                              }
                            },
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
