import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppbar(
        userName: "Aung Aung",
        phoneNumber: "097856343342",
        userImageUrl:
            "https://images.unsplash.com/photo-1740252117044-2af197eea287?q=80&w=1160&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
        actions: [
          IconButton(
            onPressed: ()=> context.push("/transactions"),
            icon: Icon(
              PhosphorIconsRegular.clockCounterClockwise,
              size: 18,
              color: AppColors.primary,
            ),
          ),
          SizedBox(width: 8,)
        ],
      ),
      body: Text("Wallet screen"),
    );
  }
}
