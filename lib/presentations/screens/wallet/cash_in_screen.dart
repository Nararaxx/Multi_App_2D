import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/amount_selector.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_methods_selector.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:base_2d3d_kit/providers/payment_method_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CashInScreen extends ConsumerStatefulWidget {
  const CashInScreen({super.key});

  @override
  ConsumerState<CashInScreen> createState() => _CashInScreenState();
}

class _CashInScreenState extends ConsumerState<CashInScreen> {
  String? selectedBankId;
  int? selectedAmount;
  final TextEditingController amountController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    amountController.addListener(_onAmountChanged);
  }

  @override
  void dispose() {
    amountController.removeListener(_onAmountChanged);
    amountController.dispose();
    super.dispose();
  }

  void _onAmountChanged() {
    if (amountController.text.isNotEmpty && 
      amountController.text != selectedAmount?.toString()) {
      setState(() {
        selectedAmount = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final userData = ref.watch(authProvider).value?.user;
    final textTheme = Theme.of(context).textTheme;
    final paymentMethodsState = ref.watch(paymentMethodProvider);

    return Scaffold(
      appBar: MyAppbar(title: "cash_in".tr(), onBackPress: () => context.pop()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 32),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                  color: AppColors.cardBg,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: .2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    paymentMethodsState.when(
                      loading: () => Skeletonizer(
                        enabled: true,
                        child: PaymentMethodSelector(
                          methods: List.generate(
                            3,
                            (index) => {
                              "id": "$index",
                              "name": "Loading Bank",
                              "image": "",
                            },
                          ),
                          selectedMethodId: null,
                          onSelect: (val) {},
                        ),
                      ),
                      error: (error, stack) => Center(
                        child: EmptyStateWidget(
                          icon: PhosphorIcons.empty(),
                          title: "no_payment_methods".tr(),
                          description: "no_payment_methods_desc".tr(),
                        ),
                      ),
                      data: (state) {
                        if (state.paymentMethods.isEmpty) {
                          return Center(
                            child: EmptyStateWidget(
                              icon: PhosphorIcons.empty(),
                              title: "no_payment_methods".tr(),
                              description: "no_payment_methods_desc".tr(),
                            ),
                          );
                        }
        
                        final formattedMethods = state.paymentMethods.map((
                          method,
                        ) {
                          return {
                            "id": method.id.toString(),
                            "name": method.paymentName,
                            "image": method.imgUrl,
                          };
                        }).toList();


                        if (selectedBankId == null && formattedMethods.isNotEmpty) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            setState(() {
                              selectedBankId = formattedMethods.first['id'].toString();
                            });
                          });
                        }
        
                        return PaymentMethodSelector(
                          methods: formattedMethods,
                          selectedMethodId: selectedBankId,
                          onSelect: (val) => setState(() => selectedBankId = val),
                        );
                      },
                    ),
        
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Text("balance".tr(), style: textTheme.bodyMedium),
                    ),
                    const SizedBox(height: 12),
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0),
                      child: Text(
                        "${userData?.balance ?? "0"} ${"kyat".tr()}",
                        style: textTheme.headlineMedium,
                      ),
                    ),
                    const SizedBox(height: 20),
                    AmountSelector(
                      selectedAmount: selectedAmount,
                      amountController: amountController,
                      onAmountSelected: (amt) => setState(() => selectedAmount = amt),
                    ),
                    
                    const SizedBox(height: 30),
                    AppButton(
                      text: "continue".tr(),
                      onPressed:
                          paymentMethodsState.value?.paymentMethods.isEmpty ??
                              true
                          ? null
                          : () {
                              final finalAmount = amountController.text.isNotEmpty
                                  ? int.tryParse(amountController.text)
                                  : selectedAmount;
        
                              if (selectedBankId != null && finalAmount != null && _formKey.currentState!.validate()) {
                                final rawMethods =
                                    paymentMethodsState.value?.paymentMethods ??
                                    [];
                                final selectedMethodModel = rawMethods.firstWhere(
                                  (m) => m.id.toString() == selectedBankId,
                                );
        
                                context.push(
                                  '/cash-in-confirm',
                                  extra: {
                                    "paymentMethod": selectedMethodModel,
                                    "amount": finalAmount,
                                  },
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: AppColors.error,
                                    content: Text(
                                      selectedBankId == null 
                                          ? "please_select_bank".tr() 
                                          : "please_select_amt".tr(),
                                      style: textTheme.bodySmall?.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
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