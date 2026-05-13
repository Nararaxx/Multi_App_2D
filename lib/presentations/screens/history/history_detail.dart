import 'package:base_2d3d_kit/presentations/widgets/common/app_table.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HistoryDetail extends StatelessWidget {
  const HistoryDetail({super.key});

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
          title: "28 Apr 2026",
          onBackPress: () => context.pop(),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              AppTable(
                headers: const ["no", "lucky_number", "amount"],
                rows: const [
                  ["1", "24", "6,000 ကျပ်"],
                  ["2", "34", "6,000 ကျပ်"],
                  ["3", "54", "6,000 ကျပ်"],
                  ["4", "76", "6,000 ကျပ်"],
                  ["5", "23", "6,000 ကျပ်"],
                ],
                footer: [
                  FooterCell(text: "total_amount", flex: 2),
                  FooterCell(text: "30,000 ကျပ်", flex: 1),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
