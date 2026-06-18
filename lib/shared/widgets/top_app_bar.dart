import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_typography.dart';

class TopAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isOffline;

  const TopAppBar({super.key, this.isOffline = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      decoration: const BoxDecoration(
        color: AppColors.paper,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.cardLow,
                  border: Border.all(color: AppColors.line),
                  borderRadius: BorderRadius.circular(18),
                ),
                alignment: Alignment.center,
                child: const Icon(Symbols.person, size: 18, color: AppColors.muted),
              ),
              const SizedBox(width: 10),
              Text(
                'FieldPulse',
                style: AppTypography.textTheme.headlineMedium?.copyWith(
                  color: AppColors.teal,
                ),
              ),
            ],
          ),
          Icon(
            isOffline ? Symbols.signal_cellular_off : Symbols.signal_cellular_alt,
            color: isOffline ? AppColors.red : AppColors.ink,
            size: 20,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56);
}
