import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_badge.dart';
import '../../../shared/widgets/app_button.dart';
import 'package:go_router/go_router.dart';

class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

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
          child: AppBar(
            backgroundColor: Colors.transparent,
            leading: IconButton(
              icon: const Icon(Symbols.arrow_back, color: AppColors.ink),
              onPressed: () => context.pop(),
            ),
            title: Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.teal,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  alignment: Alignment.center,
                  child: const Icon(Symbols.person, size: 14, color: Colors.white),
                ),
                const SizedBox(width: 8),
                Text(
                  'FieldPulse',
                  style: AppTypography.textTheme.headlineMedium?.copyWith(
                    color: AppColors.teal,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            actions: const [
              Icon(Symbols.signal_cellular_alt, color: AppColors.ink, size: 20),
              SizedBox(width: 20),
            ],
          ),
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
                  Text('Complete visit · TASK-2291', style: AppTypography.textTheme.displaySmall),
                  const SizedBox(height: 2),
                  Text('Inspect transformer T-14, Site B', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(Symbols.location_on, size: 18, color: AppColors.teal),
                                const SizedBox(width: 6),
                                Text('GPS verification', style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 12)),
                              ],
                            ),
                            const AppBadge(text: 'Captured', type: AppBadgeType.green),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '31.4659° N, 74.2762° E · accuracy ±4m',
                          style: AppTypography.textTheme.labelMedium?.copyWith(fontSize: 12, color: AppColors.muted),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'SITE PHOTOS',
                    style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.inkSoft),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _buildPhotoTile(isAdd: false)),
                      const SizedBox(width: 8),
                      Expanded(child: _buildPhotoTile(isAdd: false)),
                      const SizedBox(width: 8),
                      Expanded(child: _buildPhotoTile(isAdd: true)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'VISIT NOTES',
                    style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.inkSoft),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 90,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      border: Border.all(color: AppColors.line, width: 1.5),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      'Transformer oil levels normal. Replaced cooling fan relay. Minor corrosion on terminal box — flagged for follow-up.',
                      style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.inkSoft),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'COMPLETION PROOF',
                    style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.inkSoft),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      border: Border.all(color: AppColors.line, width: 1.5),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Symbols.description, size: 18, color: AppColors.muted),
                            const SizedBox(width: 8),
                            Text(
                              'inspection_checklist.pdf',
                              style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.inkSoft),
                            ),
                          ],
                        ),
                        const AppBadge(text: 'Uploaded', type: AppBadgeType.green),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  AppButton(
                    text: 'Submit visit verification',
                    type: AppButtonType.teal,
                    isFullWidth: true,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoTile({required bool isAdd}) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: isAdd ? null : const LinearGradient(colors: [Color(0xFFE4E8EE), Color(0xFFD2D9E2)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          border: isAdd ? Border.all(color: AppColors.muted, width: 1.5) : null,
          color: isAdd ? Colors.transparent : null,
        ),
        alignment: Alignment.center,
        child: Icon(
          isAdd ? Symbols.add : Symbols.photo_camera,
          color: AppColors.muted,
          size: 24,
        ),
      ),
    );
  }
}
