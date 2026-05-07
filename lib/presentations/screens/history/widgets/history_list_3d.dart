import 'package:base_2d3d_kit/presentations/screens/history/widgets/history_card.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HistoryList3D extends StatelessWidget {
  const HistoryList3D({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> dummy3D = [
      {
        "id": "1",
        "bet": "123, 456, 789",
        "amount": "10,000",
        "date": "28 Apr 2026",
        "time": "04:00 PM",
      },
      {
        "id": "2",
        "bet": "321, 654, 987",
        "amount": "11,000",
        "date": "29 Apr 2026",
        "time": "04:00 PM",
      },
    ];
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: dummy3D.length,
      separatorBuilder: (_, _) => const SizedBox(height: 4),
      itemBuilder: (context, index) => HistoryCard(
        data: dummy3D[index],
        onTap: () => context.push("/history-detail"),
      ),
    );
  }
}
