import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TransactionsScreen extends StatelessWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(
        title: "ငွေသွင်းငွေထုတ် မှတ်တမ်း",
        onBackPress: () => context.pop(),
      ),
      body: Text("Transactions screen"),
    );
  }
}
