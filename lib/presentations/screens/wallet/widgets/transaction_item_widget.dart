import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:base_2d3d_kit/core/utils/datetime_utils.dart';
import 'package:base_2d3d_kit/models/transaction_model.dart';
import 'package:base_2d3d_kit/presentations/screens/wallet/widgets/status_badge.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class TransactionItemWidget extends StatelessWidget {
  final TransactionModel transaction;

  const TransactionItemWidget({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final bool isCashOut = transaction.transactionType == "WITHDRAW";

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
      ),
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.0),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
              ),
            ),
            child: Center(
              child: SizedBox(
                width: 28,
                height: 28,
                child: SvgPicture.asset(
                  isCashOut
                      ? "assets/images/cash_out_icon.svg"
                      : "assets/images/cash_in_icon.svg",
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isCashOut ? "ငွေထုတ်" : "ငွေသွင်း",
                  style: textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      "Transaction ID",
                      style: textTheme.labelSmall?.copyWith(
                        color: Colors.black.withValues(alpha: .5),
                        fontFamily: GoogleFonts.poppins().fontFamily,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Flexible(
                      child: Text(
                        " : ${transaction.transactionCode ?? '-'}",
                        style: textTheme.labelSmall?.copyWith(
                          color: Colors.black.withValues(alpha: .5),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  DateTimeUtils.convertDateFormat(
                    transaction.createdAt.toString(),
                  ),
                  style: textTheme.labelSmall?.copyWith(
                    color: Colors.black.withValues(alpha: .5),
                    fontFamily: GoogleFonts.poppins().fontFamily,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${isCashOut ? "-" : "+"} ${NumberFormat("#,##0").format(transaction.amount.toInt())}",
                style: textTheme.bodyMedium?.copyWith(
                  color: Colors.black,
                  fontFamily: GoogleFonts.poppins().fontFamily
                ),
              ),
              const SizedBox(height: 4),
              StatusBadge(status: transaction.status),
              const SizedBox(height: 4),
              Text(
                DateTimeUtils.formatTo12Hour(transaction.createdAt.toString()),
                style: textTheme.labelSmall?.copyWith(
                  color: Colors.black.withValues(alpha: .5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
