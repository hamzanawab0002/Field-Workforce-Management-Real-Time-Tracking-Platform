import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/top_app_bar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_badge.dart';
import '../../../shared/widgets/app_button.dart';
import '../../auth/providers/auth_provider.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  bool _sessionToken = true;
  bool _biometric = true;
  bool _encrypted = true;
  bool _backgroundLocation = false;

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
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [AppColors.teal, Color(0xFF0F766E)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    alignment: Alignment.center,
                    child: Text('AL', style: AppTypography.textTheme.titleMedium?.copyWith(color: Colors.white, fontSize: 18)),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Aliza Latif', style: AppTypography.textTheme.headlineSmall?.copyWith(fontSize: 17)),
                      const SizedBox(height: 2),
                      Text('Field Employee · ID #FE-1042', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text('SECURITY', style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.inkSoft)),
                  const SizedBox(height: 10),
                  AppCard(
                    child: Column(
                      children: [
                        _buildToggleRow(Symbols.key, 'Token-based session', _sessionToken, (v) => setState(() => _sessionToken = v)),
                        const SizedBox(height: 14),
                        _buildToggleRow(Symbols.fingerprint, 'Biometric unlock', _biometric, (v) => setState(() => _biometric = v)),
                        const SizedBox(height: 14),
                        _buildToggleRow(Symbols.lock, 'Encrypted local storage', _encrypted, (v) => setState(() => _encrypted = v)),
                        const SizedBox(height: 14),
                        _buildToggleRow(Symbols.my_location, 'Background location', _backgroundLocation, (v) => setState(() => _backgroundLocation = v)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  Text('ACTIVE SESSIONS', style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.inkSoft)),
                  const SizedBox(height: 10),
                  AppCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Pixel 8 · Lahore', style: AppTypography.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600, fontSize: 13)),
                            const SizedBox(height: 2),
                            Text('Current session · API-protected', style: AppTypography.textTheme.bodySmall?.copyWith(fontSize: 11, color: AppColors.muted)),
                          ],
                        ),
                        const AppBadge(text: 'This device', type: AppBadgeType.green),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  Text('ACCOUNT', style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.inkSoft)),
                  const SizedBox(height: 10),
                  _buildAccountRow('Change password'),
                  const SizedBox(height: 8),
                  _buildAccountRow('Privacy & permissions'),
                  const SizedBox(height: 8),
                  _buildAccountRow('App version 1.0.0 (build 42)', trailingText: 'Up to date'),
                  const SizedBox(height: 18),
                  
                  AppButton(
                    text: 'Sign out',
                    type: AppButtonType.danger,
                    isFullWidth: true,
                    onPressed: () {
                      ref.read(authProvider.notifier).logout();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleRow(IconData icon, String label, bool value, ValueChanged<bool> onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: AppColors.muted),
            const SizedBox(width: 8),
            Text(label, style: AppTypography.textTheme.bodyMedium?.copyWith(fontSize: 13)),
          ],
        ),
        SizedBox(
          height: 26,
          child: Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.white,
            activeTrackColor: AppColors.teal,
            inactiveThumbColor: Colors.white,
            inactiveTrackColor: AppColors.line,
          ),
        ),
      ],
    );
  }

  Widget _buildAccountRow(String label, {String? trailingText}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.line, width: 1.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTypography.textTheme.bodyMedium),
          if (trailingText != null)
            Text(trailingText, style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted))
          else
            const Icon(Symbols.chevron_right, size: 18, color: AppColors.muted),
        ],
      ),
    );
  }
}
