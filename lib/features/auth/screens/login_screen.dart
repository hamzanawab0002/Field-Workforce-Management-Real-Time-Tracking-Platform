import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/models/user.dart';
import '../providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  Role _selectedRole = Role.employee;
  bool _maintainSession = true;
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildHeader(),
                const SizedBox(height: 28),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildSectionTitle('Operational Role'),
                      const SizedBox(height: 8),
                      _buildRoleGrid(),
                      const SizedBox(height: 18),
                      
                      _buildSectionTitle('Corporate Email'),
                      const SizedBox(height: 8),
                      _buildEmailField(),
                      const SizedBox(height: 18),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildSectionTitle('Access Key'),
                          Text(
                            'Forgot?',
                            style: AppTypography.textTheme.labelLarge?.copyWith(
                              color: AppColors.teal,
                              fontFamily: 'Space Grotesk',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _buildPasswordField(),
                      const SizedBox(height: 18),

                      _buildToggleRow(),
                      const SizedBox(height: 18),

                      AppButton(
                        text: authState.isLoading ? 'AUTHORIZING...' : 'AUTHORIZE ACCESS',
                        isFullWidth: true,
                        type: AppButtonType.primary,
                        onPressed: authState.isLoading 
                            ? () {} 
                            : () {
                                ref.read(authProvider.notifier).login(_selectedRole);
                              },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Symbols.verified_user, size: 14, color: AppColors.muted),
                    const SizedBox(width: 6),
                    Text(
                      'AES-256 End-to-End Encrypted Environment',
                      style: AppTypography.textTheme.bodySmall?.copyWith(
                        color: AppColors.muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.teal,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: Color(0x40006A61),
                blurRadius: 30,
                offset: Offset(0, 8),
              ),
            ],
          ),
          alignment: Alignment.center,
          child: const Icon(
            Symbols.location_on,
            color: Colors.white,
            size: 32,
            fill: 1,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'FieldPulse',
          style: AppTypography.textTheme.displayMedium,
        ),
        const SizedBox(height: 6),
        Text(
          'Secure workforce portal for industrial field operations and logistics.',
          textAlign: TextAlign.center,
          style: AppTypography.textTheme.bodySmall?.copyWith(
            color: AppColors.muted,
            height: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title.toUpperCase(),
      style: AppTypography.textTheme.titleSmall?.copyWith(
        fontSize: 13,
        color: AppColors.inkSoft,
        letterSpacing: 0.52,
      ),
    );
  }

  Widget _buildRoleGrid() {
    return Row(
      children: [
        Expanded(child: _buildRoleCard(Role.employee, Symbols.engineering, 'Employee')),
        const SizedBox(width: 8),
        Expanded(child: _buildRoleCard(Role.supervisor, Symbols.supervisor_account, 'Supervisor')),
        const SizedBox(width: 8),
        Expanded(child: _buildRoleCard(Role.admin, Symbols.admin_panel_settings, 'Admin')),
      ],
    );
  }

  Widget _buildRoleCard(Role role, IconData icon, String label) {
    final isActive = _selectedRole == role;
    return GestureDetector(
      onTap: () => setState(() => _selectedRole = role),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFFF4FFFC) : Colors.transparent,
          border: Border.all(color: isActive ? AppColors.teal : AppColors.line),
          borderRadius: BorderRadius.circular(10),
          boxShadow: isActive ? [const BoxShadow(color: AppColors.teal, blurRadius: 0, spreadRadius: 0.5)] : null,
        ),
        child: Column(
          children: [
            Icon(icon, color: isActive ? AppColors.teal : AppColors.muted, size: 22),
            const SizedBox(height: 6),
            Text(
              label,
              style: AppTypography.textTheme.labelMedium?.copyWith(
                color: AppColors.inkSoft,
                fontSize: 10,
                letterSpacing: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmailField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.line, width: 1.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Symbols.mail, size: 18, color: AppColors.muted),
          const SizedBox(width: 10),
          Text(
            'name@fieldpulse.com',
            style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  Widget _buildPasswordField() {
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
          Row(
            children: [
              const Icon(Symbols.lock, size: 18, color: AppColors.muted),
              const SizedBox(width: 10),
              Text(
                _obscureText ? '••••••••••••' : 'securepassword',
                style: AppTypography.textTheme.bodyMedium?.copyWith(
                  color: AppColors.muted,
                  letterSpacing: _obscureText ? 2 : 0,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => setState(() => _obscureText = !_obscureText),
            child: Icon(
              _obscureText ? Symbols.visibility : Symbols.visibility_off,
              size: 18,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleRow() {
    return Row(
      children: [
        Switch(
          value: _maintainSession,
          onChanged: (val) => setState(() => _maintainSession = val),
          activeThumbColor: Colors.white,
          activeTrackColor: AppColors.teal,
          inactiveThumbColor: Colors.white,
          inactiveTrackColor: AppColors.line,
        ),
        const SizedBox(width: 10),
        Text(
          'Maintain active session for 30 days',
          style: AppTypography.textTheme.bodyMedium?.copyWith(
            fontSize: 13,
            color: AppColors.inkSoft,
          ),
        ),
      ],
    );
  }
}
