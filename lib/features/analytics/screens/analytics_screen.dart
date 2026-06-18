import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_badge.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: Container(
          decoration: const BoxDecoration(
            color: AppColors.paper,
            border: Border(bottom: BorderSide(color: AppColors.line)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SafeArea(
            bottom: false,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'FieldPulse',
                  style: AppTypography.textTheme.headlineMedium?.copyWith(
                    color: AppColors.ink,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Symbols.signal_cellular_alt, color: AppColors.ink, size: 20),
                    const SizedBox(width: 14),
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.cardLow,
                        border: Border.all(color: AppColors.line),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Symbols.person, size: 16, color: AppColors.muted),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Operational Analytics', style: AppTypography.textTheme.headlineSmall),
            const SizedBox(height: 4),
            Text(
              'Performance summary for the last 24 hours across all regions.',
              style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                _buildPill(Symbols.calendar_today, 'Last 24 Hours', isActive: false),
                const SizedBox(width: 8),
                _buildPill(Symbols.download, 'Export Report', isActive: true),
              ],
            ),
            const SizedBox(height: 16),
            
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: AppColors.tealLight, borderRadius: BorderRadius.circular(10)),
                        alignment: Alignment.center,
                        child: const Icon(Symbols.groups, color: AppColors.teal),
                      ),
                      const AppBadge(text: '+12%', type: AppBadgeType.green),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('ACTIVE STAFF', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.muted, fontSize: 9)),
                  const SizedBox(height: 2),
                  RichText(
                    text: TextSpan(
                      text: '1,284 ',
                      style: AppTypography.textTheme.displayMedium?.copyWith(fontSize: 26, color: AppColors.ink),
                      children: [
                        TextSpan(
                          text: '/ 1,500',
                          style: AppTypography.textTheme.titleMedium?.copyWith(fontSize: 13, color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        width: 36, height: 36,
                        decoration: BoxDecoration(color: AppColors.amberLight, borderRadius: BorderRadius.circular(10)),
                        alignment: Alignment.center,
                        child: const Icon(Symbols.assignment_turned_in, color: AppColors.amberDeep),
                      ),
                      const AppBadge(text: '+2.4%', type: AppBadgeType.green),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text('ATTENDANCE RATE', style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.muted, fontSize: 9)),
                  const SizedBox(height: 2),
                  Text('94.8%', style: AppTypography.textTheme.displayMedium?.copyWith(fontSize: 26, color: AppColors.ink)),
                ],
              ),
            ),
            const SizedBox(height: 10),

            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('Task Completion Rate', style: AppTypography.textTheme.titleMedium),
                  const SizedBox(height: 14),
                  // Mock donut chart
                  Container(
                    height: 110,
                    alignment: Alignment.center,
                    child: Container(
                      width: 110, height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.teal, width: 14), // Simplified donut
                      ),
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('82%', style: AppTypography.textTheme.displayMedium?.copyWith(fontSize: 20)),
                          Text('OVERALL', style: AppTypography.textTheme.labelSmall?.copyWith(fontSize: 8, color: AppColors.muted)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDonutLegend('Completed', '65%', AppColors.teal),
                  const SizedBox(height: 8),
                  _buildDonutLegend('In Progress', '20%', AppColors.amberDeep),
                  const SizedBox(height: 8),
                  _buildDonutLegend('Overdue', '15%', AppColors.red),
                ],
              ),
            ),
            const SizedBox(height: 10),

            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Recent Alerts', style: AppTypography.textTheme.titleMedium),
                      const AppBadge(text: '3 CRITICAL', type: AppBadgeType.red),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildAlertRow(Symbols.error, AppColors.red, 'Sensor Failure: Region 4', '2 minutes ago · Device ID #3421'),
                  const SizedBox(height: 12),
                  _buildAlertRow(Symbols.warning, AppColors.amberDeep, 'Unscheduled Offline: Unit 7', '15 minutes ago · Manual override'),
                ],
              ),
            ),
            const SizedBox(height: 10),

            Container(
              height: 110,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFF0E1A1C), Color(0xFF14282B)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 10, left: 14,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Global Asset Tracking', style: AppTypography.textTheme.titleSmall?.copyWith(color: Colors.white)),
                        const SizedBox(height: 2),
                        Text('14 Active Regions · 2 Pending', style: AppTypography.textTheme.labelSmall?.copyWith(color: const Color(0xFFA7E8DE))),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPill(IconData icon, String text, {bool isActive = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.teal : Colors.transparent,
        border: Border.all(color: isActive ? AppColors.teal : AppColors.line),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: isActive ? Colors.white : AppColors.ink),
          const SizedBox(width: 6),
          Text(
            text,
            style: AppTypography.textTheme.titleSmall?.copyWith(
              fontSize: 12,
              color: isActive ? Colors.white : AppColors.ink,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDonutLegend(String label, String pct, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(width: 10, height: 10, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
            const SizedBox(width: 6),
            Text(label, style: AppTypography.textTheme.bodySmall),
          ],
        ),
        Text(pct, style: AppTypography.textTheme.labelMedium?.copyWith(color: AppColors.ink)),
      ],
    );
  }

  Widget _buildAlertRow(IconData icon, Color iconColor, String title, String subtitle) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTypography.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 13)),
                Text(subtitle, style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted, fontSize: 11)),
              ],
            ),
          ],
        ),
        const Icon(Symbols.chevron_right, color: AppColors.muted, size: 18),
      ],
    );
  }
}
