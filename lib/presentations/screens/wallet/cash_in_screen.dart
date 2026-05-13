import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/announcement_bar.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/payment_methods_selector.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_button.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_text_field.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

final List<Map<String, dynamic>> paymentMethods = [
  {
    "id": "kbz_pay",
    "name": "KBZ Pay",
    "image":
        "https://play-lh.googleusercontent.com/cnKJYzzHFAE5ZRepCsGVhv7ZnoDfK8Wu5z6lMefeT-45fTNfUblK_gF3JyW5VZsjFc4",
    "accounts": [
      {"account_name": "John", "account_number": "09748369097"},
      {"account_name": "Doe", "account_number": "09123456789"},
    ],
  },
  {
    "id": "wave_money",
    "name": "Wave Money",
    "image":
        "https://yt3.googleusercontent.com/ytc/AIdro_n8JoWWWC4bvYfAgoHtZtoaNwDlD7kTk_CN-g6O06CaB4o=s900-c-k-c0x00ffffff-no-rj",
    "accounts": [
      {"account_name": "Aung Aung", "account_number": "09987654321"},
    ],
  },
];

class CashInScreen extends StatefulWidget {
  const CashInScreen({super.key});

  @override
  State<CashInScreen> createState() => _CashInScreenState();
}

class _CashInScreenState extends State<CashInScreen> {
  String? selectedBank;
  int? selectedAmount;

  final List<int> chipAmounts = [
    1000,
    5000,
    10000,
    50000,
    100000,
    200000,
    400000,
    500000,
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final TextEditingController amountController = TextEditingController();

    return Scaffold(
      appBar: MyAppbar(title: "cash_in".tr(), onBackPress: () => context.pop()),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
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
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(10),
                border: BoxBorder.all(
                  color: AppColors.primary.withValues(alpha: .2),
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
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text("balance".tr(), style: textTheme.bodyMedium),
                  ),
                  SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      "10000 ${"kyat".tr()}",
                      style: textTheme.headlineMedium,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text(
                      "choose_amount".tr(),
                      style: textTheme.bodyMedium,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: chipAmounts.map((amt) {
                      return AppButton(
                        text: "$amt",
                        variant: selectedAmount == amt
                            ? AppButtonVariant.filled
                            : AppButtonVariant.outlined,
                        onPressed: () => setState(() => selectedAmount = amt),
                        width: 95,
                        borderRadius: 8,
                      );
                    }).toList(),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 24.0),
                        child: Text("or".tr(), style: textTheme.headlineSmall),
                      ),
                    ],
                  ),
                  AppTextField(
                    label: "",
                    hint: "enter_amount".tr(),
                    controller: amountController,
                    keyboardType: TextInputType.number,
                    validator: (val) {
                      if (val == null || val.isEmpty) {
                        return "please_enter_amount".tr();
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 30),
                  AppButton(
                    text: "continue".tr(),
                    onPressed: () {
                      final finalAmount = amountController.text.isNotEmpty
                          ? int.tryParse(amountController.text)
                          : selectedAmount;

                      if (selectedBank != null && finalAmount != null) {
                        context.push(
                          '/cash-in-confirm',
                          extra: {
                            "paymentMethod": paymentMethods.firstWhere(
                              (method) => method['id'] == selectedBank,
                            ),
                            "amount": finalAmount,
                          },
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: AppColors.error,
                            content: Text(
                              "Please select bank and amount",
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
    );
  }
}
