import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/models/saved_account.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_methods_selector.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/empty_state_widget.dart';
import 'package:base_2d3d_kit/providers/payment_method_provider.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AddAccountDialog extends ConsumerStatefulWidget {
  final Function(SavedAccount) onSave;
  const AddAccountDialog({super.key, required this.onSave});

  @override
  ConsumerState<AddAccountDialog> createState() => _AddAccountDialogState();
}

class _AddAccountDialogState extends ConsumerState<AddAccountDialog> {
  String? selectedBankId;
  final _formKey = GlobalKey<FormState>();
  bool _showMethodError = false;
  final nameController = TextEditingController();
  final numberController = TextEditingController();
  final passwordController = TextEditingController();

  void _handleSave() {
    setState(() {
      _showMethodError = selectedBankId == null;
    });

    if (_formKey.currentState!.validate() && selectedBankId != null) {
      final uniqueId = DateTime.now().millisecondsSinceEpoch.toString();
      final newAccount = SavedAccount(
        id: uniqueId,
        method: selectedBankId!,
        name: nameController.text.trim(),
        number: numberController.text.trim(),
        password: passwordController.text.trim(),
      );

      widget.onSave(newAccount);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final paymentMethodsState = ref.watch(paymentMethodProvider);

    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "upload_acc".tr(),
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 16),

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
                            onSelect: (val) {
                              setState(() {
                                selectedBankId = val;
                                _showMethodError = false;
                              });
                            },
                          );
                        },
                      ),

                      if (_showMethodError)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0, left: 4.0),
                          child: Text(
                            "please_select_payment_method".tr(),
                            style: textTheme.labelSmall?.copyWith(
                              color: AppColors.error,
                            ),
                          ),
                        ),

                      const SizedBox(height: 20),

                      AppTextField(
                        label: "acc_name".tr(),
                        controller: nameController,
                        hint: "မောင်မောင်",
                        validator: (val) => (val == null || val.isEmpty)
                            ? "enter_acc_name".tr()
                            : null,
                      ),
                      const SizedBox(height: 16),

                      AppTextField(
                        label: "acc_no".tr(),
                        controller: numberController,
                        hint: "**** **** **** ***",
                        keyboardType: TextInputType.number,
                        validator: (val) => (val == null || val.isEmpty)
                            ? "enter_acc_no".tr()
                            : null,
                      ),
                      const SizedBox(height: 16),

                      AppTextField(
                        label: "password".tr(),
                        hint: "••••••••",
                        isPassword: true,
                        controller: passwordController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "password_req_msg".tr();
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),
            AppButton(
              text: "con_btn".tr(),
              width: double.infinity,
              onPressed: _handleSave,
            ),
            const SizedBox(height: 12),
            AppButton(
              text: "can_btn".tr(),
              width: double.infinity,
              variant: AppButtonVariant.outlined,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}
