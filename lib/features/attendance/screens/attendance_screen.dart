import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/top_app_bar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_progress_bar.dart';

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  bool _isCheckedIn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            _buildCheckInArea(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildMetadataCard(),
                  const SizedBox(height: 12),
                  _buildWeeklySummaryCard(),
                  const SizedBox(height: 12),
                  _buildMapSnippet(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCheckInArea() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
      child: Column(
        children: [
          Text(
            'CURRENT SESSION',
            style: AppTypography.textTheme.titleSmall?.copyWith(
              fontSize: 13,
              color: AppColors.inkSoft,
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () => setState(() => _isCheckedIn = !_isCheckedIn),
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                color: _isCheckedIn ? AppColors.ink : AppColors.teal,
                shape: BoxShape.circle,
                border: Border.all(
                  color: _isCheckedIn ? AppColors.inkSoft.withOpacity(0.3) : const Color(0x2E008378), // 0.18 opacity
                  width: 6,
                ),
                boxShadow: [
                  BoxShadow(
                    color: _isCheckedIn ? AppColors.ink.withOpacity(0.1) : const Color(0x1400685F), // 0.08 opacity
                    spreadRadius: 8,
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _isCheckedIn ? Symbols.waving_hand : Symbols.fingerprint,
                    size: 44,
                    color: Colors.white,
                    fill: 1,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _isCheckedIn ? 'CHECK OUT' : 'CHECK IN',
                    style: AppTypography.textTheme.headlineSmall?.copyWith(
                      letterSpacing: 0.72, // 0.04em
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.card,
              border: Border.all(color: AppColors.line),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.green,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'GPS ACTIVE · SIGNAL STRENGTH: 94%',
                  style: AppTypography.textTheme.labelMedium?.copyWith(
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMetadataCard() {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TERMINAL METADATA',
                style: AppTypography.textTheme.titleSmall?.copyWith(
                  fontSize: 13,
                  color: AppColors.inkSoft,
                ),
              ),
              const Icon(Symbols.location_on, color: AppColors.teal, size: 20),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            'COORDINATES',
            style: AppTypography.textTheme.labelSmall?.copyWith(
              fontSize: 9,
              color: AppColors.muted,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '31.5204° N, 74.3587° E',
            style: AppTypography.textTheme.labelLarge?.copyWith(
              fontSize: 15,
              color: AppColors.ink,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 14),
          Container(height: 1, color: AppColors.line),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DEVICE SYNC',
                    style: AppTypography.textTheme.labelSmall?.copyWith(
                      fontSize: 9,
                      color: AppColors.muted,
                      letterSpacing: 0.9,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Jazz · Pixel 8 Pro',
                    style: AppTypography.textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'ACCURACY',
                    style: AppTypography.textTheme.labelSmall?.copyWith(
                      fontSize: 9,
                      color: AppColors.muted,
                      letterSpacing: 0.9,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '±2.4 Meters',
                    style: AppTypography.textTheme.bodyMedium?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWeeklySummaryCard() {
    return AppCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'WEEKLY SUMMARY',
                style: AppTypography.textTheme.titleSmall?.copyWith(
                  fontSize: 13,
                  color: AppColors.inkSoft,
                ),
              ),
              Row(
                children: [
                  for (int i = 0; i < 3; i++)
                    Container(
                      margin: const EdgeInsets.only(right: 4),
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: AppColors.teal, shape: BoxShape.circle),
                    ),
                  for (int i = 0; i < 2; i++)
                    Container(
                      margin: EdgeInsets.only(right: i == 1 ? 0 : 4),
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: AppColors.line, shape: BoxShape.circle),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: _buildStatTile('04', 'Present', AppColors.teal, const Color(0x59CCFBF1))),
              const SizedBox(width: 10),
              Expanded(child: _buildStatTile('01', 'Late', AppColors.amber, const Color(0x66FEF3C7))),
              const SizedBox(width: 10),
              Expanded(child: _buildStatTile('00', 'Absent', AppColors.red, const Color(0x66FEE2E2))),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Weekly Goal',
                style: AppTypography.textTheme.bodyMedium?.copyWith(fontSize: 13, fontWeight: FontWeight.w500),
              ),
              Text(
                '32 / 40 hrs',
                style: AppTypography.textTheme.labelMedium?.copyWith(fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const AppProgressBar(progress: 0.8),
        ],
      ),
    );
  }

  Widget _buildStatTile(String num, String label, Color fgColor, Color bgColor) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: fgColor.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Text(num, style: AppTypography.textTheme.displayMedium?.copyWith(fontSize: 20, color: fgColor)),
          const SizedBox(height: 2),
          Text(
            label.toUpperCase(),
            style: AppTypography.textTheme.labelSmall?.copyWith(fontSize: 9, color: AppColors.inkSoft),
          ),
        ],
      ),
    );
  }

  Widget _buildMapSnippet() {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0E1A1C), Color(0xFF14282B)],
        ),
      ),
      child: Stack(
        children: [
          // Mocking map grid
          Positioned.fill(
            child: Opacity(
              opacity: 0.1,
              child: Container(color: Colors.white),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 14,
            child: Row(
              children: [
                const Icon(Symbols.near_me, color: Colors.white, size: 14),
                const SizedBox(width: 6),
                Text(
                  'SITE: PIER 57 TECH HUB',
                  style: AppTypography.textTheme.labelMedium?.copyWith(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
