import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

enum AppBadgeType { green, amber, red, teal, ink, gray, secondary }

class AppBadge extends StatelessWidget {
  final String text;
  final AppBadgeType type;

  const AppBadge({
    super.key,
    required this.text,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color fgColor;

    switch (type) {
      case AppBadgeType.green:
        bgColor = AppColors.greenLight;
        fgColor = AppColors.green;
        break;
      case AppBadgeType.amber:
        bgColor = AppColors.amberLight;
        fgColor = AppColors.amberDeep;
        break;
      case AppBadgeType.red:
        bgColor = AppColors.redLight;
        fgColor = AppColors.red;
        break;
      case AppBadgeType.teal:
        bgColor = AppColors.tealLight;
        fgColor = AppColors.teal;
        break;
      case AppBadgeType.ink:
        bgColor = AppColors.ink;
        fgColor = Colors.white;
        break;
      case AppBadgeType.gray:
        bgColor = AppColors.cardHigh;
        fgColor = AppColors.inkSoft;
        break;
      case AppBadgeType.secondary:
        bgColor = const Color(0xFFD7E0F4);
        fgColor = const Color(0xFF5A6374);
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text.toUpperCase(),
        style: AppTypography.textTheme.labelSmall?.copyWith(
          color: fgColor,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}
