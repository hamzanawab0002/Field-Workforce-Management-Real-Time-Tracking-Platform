import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/top_app_bar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_badge.dart';
import '../../../shared/widgets/app_progress_bar.dart';
import '../../../shared/widgets/app_button.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 100), // padding for FAB
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Active Assignments', style: AppTypography.textTheme.headlineSmall),
                  const AppBadge(text: '3 Remaining', type: AppBadgeType.gray),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Field ID: 49202-A | Tech Sector 7',
                style: AppTypography.textTheme.labelMedium?.copyWith(color: AppColors.muted),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  _buildPill('All Tasks', isActive: true),
                  const SizedBox(width: 8),
                  _buildPill('Critical'),
                  const SizedBox(width: 8),
                  _buildPill('Maintenance'),
                ],
              ),
              const SizedBox(height: 16),
              
              _buildTaskCard(
                badgeText: 'Due Today',
                badgeType: AppBadgeType.amber,
                title: 'Inspect transformer',
                icon: Symbols.bolt,
                iconBg: AppColors.tealLight,
                iconColor: AppColors.teal,
                subtitleLabel: 'Location',
                subtitleValue: 'GRID-STATION-EAST-04',
                progress: 0.65,
                progressText: '65%',
                progressColor: AppColors.teal,
                btn1Text: 'View Details',
                btn2Text: 'Update Status',
              ),
              const SizedBox(height: 10),
              
              _buildTaskCard(
                badgeText: 'In Progress',
                badgeType: AppBadgeType.teal,
                title: 'Cable fault check',
                icon: Symbols.tune,
                iconBg: AppColors.cardLow,
                iconColor: AppColors.inkSoft,
                subtitleLabel: 'Deadline',
                subtitleValue: '17:30 - JUL 24',
                progress: 0.20,
                progressText: '20%',
                progressColor: AppColors.secondaryFixedVariant,
                btn1Text: 'Open Map',
                btn2Text: 'Update Status',
              ),
              const SizedBox(height: 10),
              
              const DashedCard(icon: Symbols.add_circle, label: 'Assign New Task'),
              const SizedBox(height: 24),
              
              Text(
                'SYSTEM PERFORMANCE',
                style: AppTypography.textTheme.titleSmall?.copyWith(
                  fontSize: 13,
                  color: AppColors.inkSoft,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'AVG. RESPONSE',
                            style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.muted, fontSize: 9),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '14.2m',
                            style: AppTypography.textTheme.displayMedium?.copyWith(fontSize: 22, color: AppColors.teal),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AppCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'COMPLETION RATE',
                            style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.muted, fontSize: 9),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '92%',
                            style: AppTypography.textTheme.displayMedium?.copyWith(fontSize: 22),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.teal,
        foregroundColor: Colors.white,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: const Icon(Symbols.add, size: 24),
      ),
    );
  }

  Widget _buildPill(String text, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.teal : Colors.transparent,
        border: Border.all(color: isActive ? AppColors.teal : AppColors.line),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: AppTypography.textTheme.titleSmall?.copyWith(
          fontSize: 12,
          color: isActive ? Colors.white : AppColors.ink,
        ),
      ),
    );
  }

  Widget _buildTaskCard({
    required String badgeText,
    required AppBadgeType badgeType,
    required String title,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String subtitleLabel,
    required String subtitleValue,
    required double progress,
    required String progressText,
    required Color progressColor,
    required String btn1Text,
    required String btn2Text,
  }) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppBadge(text: badgeText, type: badgeType),
              const Icon(Symbols.more_vert, size: 18, color: AppColors.muted),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: AppTypography.textTheme.titleLarge),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
                alignment: Alignment.center,
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(subtitleLabel.toUpperCase(), style: AppTypography.textTheme.labelSmall?.copyWith(fontSize: 9, color: AppColors.muted)),
                  const SizedBox(height: 2),
                  Text(subtitleValue, style: AppTypography.textTheme.labelMedium?.copyWith(fontSize: 12, color: AppColors.ink)),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Progress', style: AppTypography.textTheme.titleSmall),
              Text(progressText, style: AppTypography.textTheme.titleSmall?.copyWith(color: progressColor)),
            ],
          ),
          const SizedBox(height: 6),
          AppProgressBar(progress: progress, color: progressColor),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: AppButton(
                  text: btn1Text,
                  type: AppButtonType.outline,
                  onPressed: () {},
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AppButton(
                  text: btn2Text,
                  type: AppButtonType.teal,
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
