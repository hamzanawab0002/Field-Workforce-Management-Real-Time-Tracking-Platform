import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

enum AppButtonType { primary, teal, outline, danger }

class AppButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final AppButtonType type;
  final bool isFullWidth;

  const AppButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = AppButtonType.primary,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color fgColor;
    BorderSide? side;

    switch (type) {
      case AppButtonType.primary:
        bgColor = AppColors.ink;
        fgColor = Colors.white;
        break;
      case AppButtonType.teal:
        bgColor = AppColors.teal;
        fgColor = Colors.white;
        break;
      case AppButtonType.outline:
        bgColor = Colors.transparent;
        fgColor = AppColors.ink;
        side = const BorderSide(color: AppColors.line, width: 1.5);
        break;
      case AppButtonType.danger:
        bgColor = AppColors.red;
        fgColor = Colors.white;
        break;
    }

    final button = ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: fgColor,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: side ?? BorderSide.none,
        ),
        textStyle: AppTypography.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      onPressed: onPressed,
      child: Text(text),
    );

    if (isFullWidth) {
      return SizedBox(width: double.infinity, child: button);
    }
    return button;
  }
}
