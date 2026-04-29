import 'package:billion_mobile/core/theme/app_colors.dart';
import 'package:billion_mobile/presentations/widgets/app_button.dart';
import 'package:billion_mobile/presentations/widgets/layout/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class CertificatesListScreen extends StatelessWidget {
  const CertificatesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MyAppbar(title: "My Certificates"),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        itemCount: 1,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return const CertificateCard(
            title: "N5 Completion Certificate",
            issuedDate: "2023-12-15",
            academy: "BILLION ACADEMY",
          );
        },
      ),
    );
  }
}

class CertificateCard extends StatelessWidget {
  final String title;
  final String issuedDate;
  final String academy;

  const CertificateCard({
    super.key,
    required this.title,
    required this.issuedDate,
    required this.academy,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Icon Container
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF7ED), // Very light orange
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  PhosphorIcons.medal(),
                  color: Colors.orange,
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              // Text Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Issued on $issuedDate",
                      style: textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      academy.toUpperCase(),
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.primaryDark,
                        letterSpacing: 1.1,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          // Action Buttons
          SizedBox(
            height: 40,
            child: Row(
              children: [
                Expanded(
                  child: AppButton(
                    text: "View",
                    startIcon: PhosphorIcons.eye(),
                    onPressed: () {},
                    variant: AppButtonVariant.filled,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppButton(
                    text: "PDF File",
                    startIcon: PhosphorIcons.download(),
                    onPressed: () {},
                    variant: AppButtonVariant.filled,
                    backgroundColor: AppColors.background,
                    foregroundColor: AppColors.primaryDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
