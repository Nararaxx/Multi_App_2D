import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/presentations/widgets/common/app_table.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HistoryDetail extends StatelessWidget {
  final dynamic order;
  const HistoryDetail({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        context.pop();
      },
      child: Scaffold(
        appBar: MyAppbar(
          title: DateTimeUtils.convertDateFormat(order?.createdAt ?? ""),
          onBackPress: () => context.pop(),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              AppTable(
                headers: const ["no", "lucky_number", "amount"],
                rows: List.generate(order.bets.length, (index) {
                  final item = order.bets[index];
                  return [
                    "${index + 1}",
                    "${item.number ?? ''}",
                    "${item.amount ?? 0} ${"kyat".tr()}",
                  ];
                }),
                footer: [
                  FooterCell(text: "total_amount", flex: 2),
                  FooterCell(text: "${order.amount} ${"kyat".tr()}", flex: 1),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
