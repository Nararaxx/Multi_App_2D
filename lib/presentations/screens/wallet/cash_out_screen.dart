import 'package:base_2d3d_kit/core/storage/local_storage.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/saved_account.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/cash_in_screen.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/utils/dashed_border_painter.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/add_account_dialog.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_methods_selector.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/saved_accounts_list.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CashOutScreen extends StatefulWidget {
  const CashOutScreen({super.key});

  @override
  State<CashOutScreen> createState() => _CashOutScreenState();
}

class _CashOutScreenState extends State<CashOutScreen> {
  final _formKey = GlobalKey<FormState>();
  String? selectedBank;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  List<SavedAccount> savedAccounts = [];

  @override
  void initState() {
    super.initState();
    _loadSavedAccounts();
  }

  @override
  void dispose() {
    nameController.dispose();
    numberController.dispose();
    passwordController.dispose();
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
      selectedBank = account.method;
      nameController.text = account.name;
      numberController.text = account.number;
    });
    _formKey.currentState?.validate();
  }

  void _handleCashOut() {
    if (selectedBank == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("please_select_bank".tr())));
      return;
    }

    if (_formKey.currentState!.validate()) {
      debugPrint(
        "Validated! Method: $selectedBank, Name: ${nameController.text}",
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FF),
      appBar: MyAppbar(
        title: "cash_out".tr(),
        onBackPress: () => context.pop(),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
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
                    PaymentMethodSelector(
                      methods: paymentMethods,
                      selectedMethodId: selectedBank,
                      onSelect: (val) => setState(() => selectedBank = val),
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
                                (a) => a.number == account.number,
                              );
                              await LocalStorage.saveAccounts(savedAccounts);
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
                    const SizedBox(height: 30),
                    AppButton(text: "con_btn".tr(), onPressed: _handleCashOut),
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
