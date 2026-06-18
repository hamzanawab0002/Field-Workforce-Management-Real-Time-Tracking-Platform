import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/top_app_bar.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const TopAppBar(),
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
                  Text('Notifications', style: AppTypography.textTheme.displaySmall),
                  const SizedBox(height: 2),
                  Text('4 unread', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildNotification(
                    icon: Symbols.assignment,
                    iconBg: AppColors.tealLight,
                    iconColor: AppColors.teal,
                    title: 'New task assigned',
                    subtitle: '"Customer site survey — Bahria Town" assigned by S. Raza',
                    time: '2 min ago',
                  ),
                  _buildNotification(
                    icon: Symbols.schedule,
                    iconBg: AppColors.redLight,
                    iconColor: AppColors.red,
                    title: 'Deadline reminder',
                    subtitle: 'TASK-2291 is due in 3 hours',
                    time: '25 min ago',
                  ),
                  _buildNotification(
                    icon: Symbols.location_on,
                    iconBg: AppColors.amberLight,
                    iconColor: AppColors.amberDeep,
                    title: 'Attendance alert',
                    subtitle: 'You haven\'t checked in yet — it\'s 9:15 AM',
                    time: '1 hr ago',
                  ),
                  _buildNotification(
                    icon: Symbols.check_circle,
                    iconBg: AppColors.greenLight,
                    iconColor: AppColors.green,
                    title: 'Status update',
                    subtitle: 'TASK-2280 marked as completed by you',
                    time: 'Yesterday',
                  ),
                  _buildNotification(
                    icon: Symbols.sync,
                    iconBg: AppColors.tealLight,
                    iconColor: AppColors.teal,
                    title: 'Sync complete',
                    subtitle: 'Offline records synced successfully',
                    time: 'Yesterday',
                    isRead: true,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotification({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String time,
    bool isRead = false,
  }) {
    return Opacity(
      opacity: isRead ? 0.6 : 1.0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.line)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(color: iconBg, borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center,
              child: Icon(icon, color: iconColor, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 13)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppTypography.textTheme.bodySmall?.copyWith(fontSize: 12, color: AppColors.muted)),
                  const SizedBox(height: 3),
                  Text(time, style: AppTypography.textTheme.labelMedium?.copyWith(color: AppColors.muted)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
