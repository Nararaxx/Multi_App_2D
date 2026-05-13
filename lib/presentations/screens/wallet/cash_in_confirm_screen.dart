import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_account_card.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_datetime_picker.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CashInConfirmScreen extends StatefulWidget {
  const CashInConfirmScreen({super.key});

  @override
  State<CashInConfirmScreen> createState() => _CashInConfirmScreenState();
}

class _CashInConfirmScreenState extends State<CashInConfirmScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController dateController = TextEditingController();
  final TextEditingController transactionIdController = TextEditingController();
  final TextEditingController accountNameController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();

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
    final textTheme = Theme.of(context).textTheme;
    final Map<String, dynamic>? data =
        GoRouterState.of(context).extra as Map<String, dynamic>?;

    final int amount = data?['amount'] ?? 0;
    final Map<String, dynamic>? paymentMethod = data?['paymentMethod'];
    final List<dynamic> accounts = paymentMethod?['accounts'] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FF),
      appBar: MyAppbar(title: "cash_in".tr(), onBackPress: () => context.pop()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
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
                  border: Border.all(color: Colors.blue.withValues(alpha: 0.2)),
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

                    ...accounts.map((account) {
                      return PaymentAccountCard(
                        accountName: account['account_name'],
                        accountNumber: account['account_number'],
                        imageUrl: paymentMethod?["image"],
                      );
                    }),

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
                      text: "con_btn".tr(),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          debugPrint(
                            "Selected Date & Time: ${dateController.text}",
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
