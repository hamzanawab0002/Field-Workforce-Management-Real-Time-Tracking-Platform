import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/top_app_bar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_badge.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_progress_bar.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56 + 32),
        child: Column(
          children: [
            Container(
              color: AppColors.ink,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  Container(
                    width: 7, height: 7,
                    decoration: const BoxDecoration(color: AppColors.amber, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'NO CONNECTION — 4 ACTIONS QUEUED',
                    style: AppTypography.textTheme.labelMedium?.copyWith(color: Colors.white, letterSpacing: 0.44),
                  ),
                ],
              ),
            ),
            const TopAppBar(isOffline: true),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pending sync', style: AppTypography.textTheme.displaySmall),
                  const SizedBox(height: 2),
                  Text('These will upload automatically once you\'re back online', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildQueueCard(Symbols.schedule, 'Check-in recorded', '8:58 AM · cached locally'),
                  const SizedBox(height: 12),
                  _buildQueueCard(Symbols.photo_camera, '2 site photos', 'TASK-2291 · 1.4 MB stored'),
                  const SizedBox(height: 12),
                  _buildQueueCard(Symbols.location_on, '38 location pings', 'Last 22 minutes'),
                  const SizedBox(height: 12),
                  _buildQueueCard(Symbols.description, 'Visit notes draft', 'TASK-2291'),
                  const SizedBox(height: 18),
                  
                  AppCard(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Local storage used', style: AppTypography.textTheme.bodySmall),
                            Text('12.4 MB / 50 MB', style: AppTypography.textTheme.labelMedium),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const AppProgressBar(progress: 0.25, color: AppColors.amber),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Opacity(
                    opacity: 0.5,
                    child: AppButton(
                      text: 'Retry sync now',
                      type: AppButtonType.outline,
                      isFullWidth: true,
                      onPressed: () {},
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

  Widget _buildQueueCard(IconData icon, String title, String subtitle) {
    return AppCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 34, height: 34,
                decoration: BoxDecoration(color: AppColors.tealLight, borderRadius: BorderRadius.circular(10)),
                alignment: Alignment.center,
                child: Icon(icon, color: AppColors.teal, size: 18),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTypography.textTheme.bodySmall?.copyWith(fontSize: 11, color: AppColors.muted)),
                ],
              ),
            ],
          ),
          const AppBadge(text: 'Queued', type: AppBadgeType.amber),
        ],
      ),
    );
  }
}
