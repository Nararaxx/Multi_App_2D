import 'package:base_2d3d_kit/presentations/screens/history/widgets/history_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HistoryList2D extends StatelessWidget {
  const HistoryList2D({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> dummy2D = [
      {
        "id": "1",
        "bet": "22, 45, 87",
        "amount": "5,000",
        "date": "28 Apr 2026",
        "time": "12:00 PM",
      },
      {
        "id": "2",
        "bet": "12, 34, 99",
        "amount": "2,000",
        "date": "27 Apr 2026",
        "time": "11:30 AM",
      },
    ];
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: dummy2D.length,
      separatorBuilder: (_, _) => const SizedBox(height: 4),
      itemBuilder: (context, index) => HistoryCard(
        data: dummy2D[index],
        onTap: () => context.push("/history-detail"),
      ),
    );
  }
}
