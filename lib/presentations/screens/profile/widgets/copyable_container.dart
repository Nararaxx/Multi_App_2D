import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class CopyableContainer extends StatelessWidget {
  final String textToCopy;
  final Widget? icon;
  final VoidCallback? onCopied;

  const CopyableContainer({
    super.key,
    required this.textToCopy,
    this.icon,
    this.onCopied,
  });

  void _copyToClipboard(BuildContext context) async {
    if (textToCopy.isEmpty) return;

    // Clipboard ပေါ်သို့ text ကို လှမ်းထည့်လိုက်ခြင်း
    await Clipboard.setData(ClipboardData(text: textToCopy));

    // Custom action ထည့်ချင်ရင်သုံးဖို့ (မထည့်ရင် အောက်က default SnackBar ပြပေးပါမယ်)
    if (onCopied != null) {
      onCopied!();
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Copied to clipboard!'),
            duration: Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: () => _copyToClipboard(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withValues(alpha: .2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                textToCopy.isEmpty ? "-" : textToCopy,
                style: textTheme.bodyMedium?.copyWith(
                  fontFamily: GoogleFonts.poppins().fontFamily,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            // icon မထည့်ပေးထားရင် မူလ icon ကိုပဲ သုံးပါမယ်
            icon ??
                Icon(const IconData(0x01, fontFamily: 'Phosphor'), size: 20),
          ],
        ),
      ),
    );
  }
}
