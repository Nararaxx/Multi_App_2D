import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/saved_account.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/utils/dashed_border_painter.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/add_account_dialog.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/amount_selector.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_methods_selector.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/saved_accounts_list.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:base_2d3d_kit/providers/auth_provider.dart';
import 'package:base_2d3d_kit/providers/payment_method_provider.dart';
import 'package:base_2d3d_kit/providers/wallet_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CashOutScreen extends ConsumerStatefulWidget {
  const CashOutScreen({super.key});

  @override
  ConsumerState<CashOutScreen> createState() => _CashOutScreenState();
}

class _CashOutScreenState extends ConsumerState<CashOutScreen> {
  String? selectedBankId;
  final _formKey = GlobalKey<FormState>();
  int? selectedAmount;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController amountController = TextEditingController();

  List<SavedAccount> savedAccounts = [];

  @override
  void initState() {
    super.initState();
    _loadSavedAccounts();
    amountController.addListener(_onAmountChanged);
  }

  @override
  void dispose() {
    amountController.removeListener(_onAmountChanged);
    nameController.dispose();
    numberController.dispose();
    passwordController.dispose();
    amountController.dispose();
    super.dispose();
  }

  void _loadSavedAccounts() {
    setState(() {
      savedAccounts = LocalStorage.getAccounts();
    });
  }

  Future<void> _saveAccount(SavedAccount account) async {
    savedAccounts.add(account);
    await LocalStorage.saveAccounts(savedAccounts);
    setState(() {});
  }

  void _onAccountSelected(SavedAccount account) {
    setState(() {
      selectedBankId = account.method;
      nameController.text = account.name;
      numberController.text = account.number;
      passwordController.text = account.password;
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _formKey.currentState?.validate();
    });
  }

  void _onAmountChanged() {
    if (amountController.text.isNotEmpty && selectedAmount != null) {
      setState(() {
        selectedAmount = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final walletStateAsync = ref.watch(walletProvider);
    final isLoading = walletStateAsync is AsyncLoading;
    final userData = ref.watch(authProvider).value?.user;
    final textTheme = Theme.of(context).textTheme;
    final paymentMethodsState = ref.watch(paymentMethodProvider);

    ref.listen(walletProvider, (previous, next) {
      next.whenOrNull(
        data: (walletState) {
          if (walletState.status == WalletActionStatus.success) {
            nameController.text = "";
            numberController.text = "";
            passwordController.text = "";
            selectedAmount = null;
            amountController.text = "";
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

    void handleCashOut() {
      final finalAmount = amountController.text.isNotEmpty
          ? int.tryParse(amountController.text)
          : selectedAmount;
      if (selectedBankId == null || finalAmount == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppColors.error,
            content: Text(
              selectedBankId == null
                  ? "please_select_bank".tr()
                  : "please_select_amt".tr(),
              style: textTheme.bodySmall?.copyWith(color: Colors.white),
            ),
          ),
        );
        return;
      }
      if (_formKey.currentState!.validate() && selectedBankId != null) {
        ref
            .read(walletProvider.notifier)
            .executeCashOut(
              amount: finalAmount,
              paymentMethodId: selectedBankId!,
              accountName: nameController.text,
              accountNumber: numberController.text,
              password: passwordController.text,
            );
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: MyAppbar(
        title: "cash_out".tr(),
        onBackPress: () => context.pop(),
      ),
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
                padding: const EdgeInsets.symmetric(
                  vertical: 16,
                  horizontal: 12,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: .1),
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

                        if (selectedBankId == null &&
                            formattedMethods.isNotEmpty) {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            setState(() {
                              selectedBankId = formattedMethods.first['id']
                                  .toString();
                            });
                          });
                        }

                        return PaymentMethodSelector(
                          methods: formattedMethods,
                          selectedMethodId: selectedBankId,
                          onSelect: (val) =>
                              setState(() => selectedBankId = val),
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        "stored_acc".tr(),
                        style: textTheme.bodySmall,
                      ),
                    ),
                    const SizedBox(height: 12),

                    savedAccounts.isEmpty
                        ? _buildEmptyAccountPlaceholder(textTheme)
                        : SavedAccountsList(
                            onDeleteAccount: (account) async {
                              savedAccounts.removeWhere(
                                (a) => a.id == account.id,
                              );
                              await LocalStorage.saveAccounts(savedAccounts);

                              if (numberController.text == account.number) {
                                nameController.clear();
                                numberController.clear();
                                passwordController.clear();
                                selectedBankId = null;
                              }
                              setState(() {});
                            },
                            accounts: savedAccounts,
                            selectedAccountNumber: numberController.text,
                            onSelect: _onAccountSelected,
                            onAddAccount: _showAddAccountDialog,
                          ),

                    const SizedBox(height: 24),
                    AppTextField(
                      label: "acc_name".tr(),
                      hint: "မောင်မောင်",
                      controller: nameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "enter_acc_name".tr();
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: "acc_no".tr(),
                      hint: "**** **** **** ***",
                      controller: numberController,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "enter_acc_no".tr();
                        }
                        if (value.length < 6) {
                          return "invalid_acc_no".tr();
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      label: "password".tr(),
                      hint: "**** **** ****",
                      controller: passwordController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "password_req_msg".tr();
                        }
                        return null;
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
                      onAmountSelected: (amt) =>
                          setState(() => selectedAmount = amt),
                    ),

                    const SizedBox(height: 30),
                    AppButton(
                      isLoading: isLoading,
                      text: "con_btn".tr(),
                      onPressed: isLoading ? null : handleCashOut,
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

  Widget _buildEmptyAccountPlaceholder(TextTheme textTheme) {
    return GestureDetector(
      onTap: _showAddAccountDialog,
      child: CustomPaint(
        painter: DashedBorderPainter(
          color: AppColors.primary.withValues(alpha: 0.2),
          dashWidth: 6,
          dashSpace: 4,
          borderRadius: 12,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(PhosphorIcons.upload(), size: 30, color: Colors.grey),
              const SizedBox(height: 8),
              Text(
                "empty_acc".tr(),
                style: textTheme.labelSmall?.copyWith(
                  color: Colors.black.withValues(alpha: .5),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 32,
                child: AppButton(
                  text: "upload_acc".tr(),
                  width: 150,
                  onPressed: _showAddAccountDialog,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAddAccountDialog() {
    showDialog(
      context: context,
      builder: (context) => AddAccountDialog(onSave: _saveAccount),
    );
  }
}
