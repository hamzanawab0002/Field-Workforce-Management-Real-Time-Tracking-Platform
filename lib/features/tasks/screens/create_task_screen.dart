import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_button.dart';
import 'package:go_router/go_router.dart';

class CreateTaskScreen extends StatelessWidget {
  const CreateTaskScreen({super.key});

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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Create task', style: AppTypography.textTheme.displaySmall),
            const SizedBox(height: 2),
            Text('Assign to a field employee', style: AppTypography.textTheme.bodySmall?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 24),

            _buildField(null, 'Task title — e.g. "Inspect feeder line"'),
            const SizedBox(height: 10),
            Container(
              height: 70,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: AppColors.card,
                border: Border.all(color: AppColors.line, width: 1.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                'Description & instructions',
                style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.muted),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _buildField(Symbols.person, 'Assign to: Ali Khan')),
                const SizedBox(width: 10),
                Expanded(child: _buildField(Symbols.event, '14 Jun, 5 PM')),
              ],
            ),
            const SizedBox(height: 10),
            _buildField(Symbols.location_on, 'Location: Model Town Site B', iconColor: AppColors.teal),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _buildField(Symbols.flag, 'Priority: High', iconColor: AppColors.amberDeep)),
                const SizedBox(width: 10),
                Expanded(child: _buildField(Symbols.sell, 'Category: Inspection')),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'ATTACHMENTS',
              style: AppTypography.textTheme.titleSmall?.copyWith(fontSize: 13, color: AppColors.inkSoft),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(child: _buildPhotoTile(Symbols.straighten, isAdd: false)),
                const SizedBox(width: 8),
                Expanded(child: _buildPhotoTile(Symbols.add, isAdd: true)),
                const SizedBox(width: 8),
                Expanded(child: _buildPhotoTile(Symbols.add, isAdd: true)),
              ],
            ),
            const SizedBox(height: 24),
            AppButton(
              text: 'Assign task',
              type: AppButtonType.teal,
              isFullWidth: true,
              onPressed: () => context.pop(),
            ),
            const SizedBox(height: 10),
            AppButton(
              text: 'Save as draft',
              type: AppButtonType.outline,
              isFullWidth: true,
              onPressed: () => context.pop(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(IconData? icon, String text, {Color iconColor = AppColors.muted}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border.all(color: AppColors.line, width: 1.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            Icon(icon, size: 18, color: iconColor),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: Text(
              text,
              style: AppTypography.textTheme.bodyMedium?.copyWith(color: AppColors.muted),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoTile(IconData icon, {required bool isAdd}) {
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
          icon,
          color: AppColors.muted,
          size: 24,
        ),
      ),
    );
  }
}
