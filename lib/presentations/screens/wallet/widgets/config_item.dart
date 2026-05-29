// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:base_2d3d_kit/core/theme/app_colors.dart';

// enum ConfigItemType { webView, viber, telegram }

// class ConfigItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool isFlipped;
//   final String? value;
//   final ConfigItemType type;

//   const ConfigItem({
//     super.key,
//     required this.icon,
//     required this.label,
//     required this.type,
//     this.isFlipped = false,
//     this.value,
//   });

//   Future<void> _handleTap(BuildContext context) async {
//     if (value == null || value!.trim().isEmpty) return;

//     String cleanValue = value!.trim();

//     switch (type) {
//       case ConfigItemType.viber:
//         await _launchViber(cleanValue);
//         break;

//       case ConfigItemType.telegram:
//         await _launchTelegram(cleanValue);
//         break;

//       case ConfigItemType.webView:
//         if (!cleanValue.startsWith('http://') && !cleanValue.startsWith('https://')) {
//           cleanValue = 'https://$cleanValue';
//         }
//         context.push('/webview?url=${Uri.encodeComponent(cleanValue)}');
//         break;
//     }
//   }

//   Future<void> _launchViber(String value) async {
//     Uri? uri;
//     String phoneNumber = value;

//     if (value.contains('viber://') || value.contains('viber.click')) {
//       uri = Uri.parse(value);
//     } 
//     else {
//       if (phoneNumber.startsWith('09')) {
//         phoneNumber = '+959${phoneNumber.substring(2)}';
//       } else if (phoneNumber.startsWith('95')) {
//         phoneNumber = '+$phoneNumber';
//       } else if (!phoneNumber.startsWith('+')) {
//         if (phoneNumber.startsWith('9')) {
//           phoneNumber = '+95$phoneNumber';
//         }
//       }
//       uri = Uri.parse('viber://chat?number=${Uri.encodeComponent(phoneNumber)}');
//     }

//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       final fallbackNumber = phoneNumber.replaceAll('+', '');
//       final webViber = Uri.parse('https://viber.click/$fallbackNumber');
//       await launchUrl(webViber, mode: LaunchMode.platformDefault);
//     }
//   }

//   // Telegram Link ချိတ်ဆက်ခြင်း Logic
//   Future<void> _launchTelegram(String value) async {
//     Uri? appUri;
//     Uri? webUri;

//     if (value.startsWith('@')) {
//       final username = value.substring(1);
//       appUri = Uri.parse('tg://resolve?domain=$username');
//       webUri = Uri.parse('https://t.me/$username');
//     } 
//     else if (value.contains('tg://') || value.contains('t.me')) {
//       appUri = Uri.parse(value.replaceAll('https://t.me/', 'tg://resolve?domain='));
//       webUri = Uri.parse(value.startsWith('tg://') 
//           ? value.replaceAll('tg://resolve?domain=', 'https://t.me/') 
//           : value);
//     } 
//     else {
//       appUri = Uri.parse('tg://resolve?domain=$value');
//       webUri = Uri.parse('https://t.me/$value');
//     }

//     if (await canLaunchUrl(appUri)) {
//       await launchUrl(appUri, mode: LaunchMode.externalApplication);
//     } else {
//       await launchUrl(webUri, mode: LaunchMode.platformDefault);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final appTheme = Theme.of(context).textTheme;

//     Widget iconWidget = Icon(icon, color: AppColors.primary);
//     if (isFlipped) {
//       iconWidget = Transform.flip(flipX: true, child: iconWidget);
//     }

//     final bool isClickable = value != null && value!.trim().isNotEmpty;

//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: AppColors.primary.withValues(alpha: .2)),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: ListTile(
//         leading: iconWidget,
//         title: Text(label, style: appTheme.bodySmall),
//         onTap: isClickable ? () => _handleTap(context) : null,
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:base_2d3d_kit/core/theme/app_colors.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum ConfigItemType { webView, viber, telegram }

class ConfigItem extends StatelessWidget {
  final IconData? icon;
  final String? imageUrl;
  final String label;
  final bool isFlipped;
  final String? value;
  final ConfigItemType type;
  final Color? iconColor;

  const ConfigItem({
    super.key,
    this.icon,
    this.imageUrl,
    required this.label,
    required this.type,
    this.isFlipped = false,
    this.value,
    this.iconColor = AppColors.primary,
  }) : assert(
         icon != null || imageUrl != null,
         'You must provide either an icon or an imageUrl',
       );

  Future<void> _handleTap(BuildContext context) async {
    if (value == null || value!.trim().isEmpty) return;

    String cleanValue = value!.trim();

    switch (type) {
      case ConfigItemType.viber:
        await _launchViber(cleanValue);
        break;

      case ConfigItemType.telegram:
        await _launchTelegram(cleanValue);
        break;

      case ConfigItemType.webView:
        if (!cleanValue.startsWith('http://') &&
            !cleanValue.startsWith('https://')) {
          cleanValue = 'https://$cleanValue';
        }
        context.push('/webview?url=${Uri.encodeComponent(cleanValue)}');
        break;
    }
  }

  Future<void> _launchViber(String value) async {
    Uri? uri;
    String phoneNumber = value;

    if (value.contains('viber://') || value.contains('viber.click')) {
      uri = Uri.parse(value);
    } else {
      if (phoneNumber.startsWith('09')) {
        phoneNumber = '+959${phoneNumber.substring(2)}';
      } else if (phoneNumber.startsWith('95')) {
        phoneNumber = '+$phoneNumber';
      } else if (!phoneNumber.startsWith('+')) {
        if (phoneNumber.startsWith('9')) {
          phoneNumber = '+95$phoneNumber';
        }
      }
      uri = Uri.parse(
        'viber://chat?number=${Uri.encodeComponent(phoneNumber)}',
      );
    }

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      final fallbackNumber = phoneNumber.replaceAll('+', '');
      final webViber = Uri.parse('https://viber.click/$fallbackNumber');
      await launchUrl(webViber, mode: LaunchMode.platformDefault);
    }
  }

  // Telegram Link ချိတ်ဆက်ခြင်း Logic
  Future<void> _launchTelegram(String value) async {
    Uri? appUri;
    Uri? webUri;

    if (value.startsWith('@')) {
      final username = value.substring(1);
      appUri = Uri.parse('tg://resolve?domain=$username');
      webUri = Uri.parse('https://t.me/$username');
    } else if (value.contains('tg://') || value.contains('t.me')) {
      appUri = Uri.parse(
        value.replaceAll('https://t.me/', 'tg://resolve?domain='),
      );
      webUri = Uri.parse(
        value.startsWith('tg://')
            ? value.replaceAll('tg://resolve?domain=', 'https://t.me/')
            : value,
      );
    } else {
      appUri = Uri.parse('tg://resolve?domain=$value');
      webUri = Uri.parse('https://t.me/$value');
    }

    if (await canLaunchUrl(appUri)) {
      await launchUrl(appUri, mode: LaunchMode.externalApplication);
    } else {
      await launchUrl(webUri, mode: LaunchMode.platformDefault);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appTheme = Theme.of(context).textTheme;

    // 1. Determine which icon widget type to render
    Widget iconWidget;

    if (imageUrl != null) {
      iconWidget = SvgPicture.asset(imageUrl!, height: 28, width: 28);
    } else {
      iconWidget = Icon(icon, color: iconColor);
    }

    // 2. Handle flipping if needed
    if (isFlipped) {
      iconWidget = Transform.flip(flipX: true, child: iconWidget);
    }

    final bool isClickable = value != null && value!.trim().isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.primary.withValues(alpha: .2)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: iconWidget,
        title: Text(label, style: appTheme.bodySmall),
        onTap: isClickable ? () => _handleTap(context) : null,
      ),
    );
  }
}
