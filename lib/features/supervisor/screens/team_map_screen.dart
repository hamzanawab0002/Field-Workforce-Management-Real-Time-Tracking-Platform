import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/top_app_bar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_badge.dart';

class TeamMapScreen extends StatelessWidget {
  const TeamMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildMapArea(),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Team Management', style: AppTypography.textTheme.headlineSmall),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColors.line),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          children: [
                            const Icon(Symbols.filter_list, size: 16, color: AppColors.ink),
                            const SizedBox(width: 6),
                            Text('Filter', style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  
                  _buildStaffCard(
                    initials: 'AK',
                    name: 'Ali Khan',
                    location: 'Sector 12, Terminal A',
                    locationIcon: Symbols.location_on,
                    badgeText: 'Active',
                    badgeType: AppBadgeType.green,
                    vehicleId: 'LV-284',
                    avatarGradient: const [AppColors.teal, Color(0xFF0F766E)],
                  ),
                  const SizedBox(height: 10),
                  
                  _buildStaffCard(
                    initials: 'MR',
                    name: 'Maria Riaz',
                    location: 'In Transit - Route 4',
                    locationIcon: Symbols.directions_car,
                    badgeText: 'Moving',
                    badgeType: AppBadgeType.amber,
                    vehicleId: 'TR-911',
                    avatarGradient: const [AppColors.secondaryFixedVariant, Color(0xFF5A6374)],
                  ),
                  const SizedBox(height: 10),
                  
                  _buildStaffCard(
                    initials: 'HS',
                    name: 'Hamza Shaikh',
                    location: 'Idle since 14:20',
                    locationIcon: Symbols.timer,
                    badgeText: 'Idle',
                    badgeType: AppBadgeType.gray,
                    vehicleId: 'ID-042',
                    avatarGradient: const [Color(0xFFA36700), Color(0xFF825100)],
                  ),
                  const SizedBox(height: 14),
                  const DashedCard(icon: Symbols.person_add, label: 'Assign New Staff Member'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMapArea() {
    return Container(
      height: 230,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF0C75E), Color(0xFF6FA98C), Color(0xFF5CB8C4)],
          stops: [0.0, 0.45, 1.0],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 14,
            left: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('LIVE STAFF', style: AppTypography.textTheme.labelSmall?.copyWith(fontSize: 9, color: AppColors.muted)),
                  Text('08 ONLINE', style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.ink)),
                ],
              ),
            ),
          ),
          Positioned(
            right: 12,
            top: 14,
            child: Column(
              children: [
                _buildMapFab(Symbols.add),
                const SizedBox(height: 8),
                _buildMapFab(Symbols.remove),
                const SizedBox(height: 8),
                _buildMapFab(Symbols.my_location, isTeal: true),
              ],
            ),
          ),
          // Mock Pins
          Positioned(
            top: 50,
            left: 60,
            child: Container(width: 16, height: 16, decoration: BoxDecoration(color: AppColors.teal, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3))),
          ),
          Positioned(
            top: 120,
            left: 120,
            child: Container(width: 18, height: 18, decoration: BoxDecoration(color: AppColors.amberDeep, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 3))),
          ),
          Positioned(
            top: 90,
            left: 160,
            child: Container(width: 12, height: 12, decoration: BoxDecoration(color: AppColors.teal, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2))),
          ),
        ],
      ),
    );
  }

  Widget _buildMapFab(IconData icon, {bool isTeal = false}) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: isTeal ? AppColors.teal : Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 2))],
      ),
      alignment: Alignment.center,
      child: Icon(
        icon,
        size: 18,
        color: isTeal ? Colors.white : AppColors.ink,
      ),
    );
  }

  Widget _buildStaffCard({
    required String initials,
    required String name,
    required String location,
    required IconData locationIcon,
    required String badgeText,
    required AppBadgeType badgeType,
    required String vehicleId,
    required List<Color> avatarGradient,
  }) {
    return AppCard(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: avatarGradient, begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(initials, style: AppTypography.textTheme.titleMedium?.copyWith(color: Colors.white)),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTypography.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(locationIcon, size: 12, color: AppColors.muted),
                      const SizedBox(width: 4),
                      Text(location, style: AppTypography.textTheme.bodySmall?.copyWith(fontSize: 11, color: AppColors.muted)),
                    ],
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppBadge(text: badgeText, type: badgeType),
              const SizedBox(height: 4),
              Text(vehicleId, style: AppTypography.textTheme.labelSmall?.copyWith(color: AppColors.muted)),
            ],
          ),
        ],
      ),
    );
  }
}
