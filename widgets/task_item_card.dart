import 'package:flutter/material.dart';
import 'package:future_planning/core/theme/app_colors.dart';
import 'package:future_planning/widgets/rounded_action_button.dart';
import 'package:future_planning/widgets/shadow_container.dart';
import 'package:future_planning/widgets/task_complete_button.dart';

class TaskItemCard extends StatelessWidget {
  const TaskItemCard({
    super.key,
    required this.title,
    required this.date,
    required this.isCompleted,
    required this.onToggleComplete,
    required this.onDelete,
    required this.onEdit,
  });

  final String title;
  final String date;
  final bool isCompleted;
  final VoidCallback onToggleComplete;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return ShadowContainer(
      margin: const EdgeInsets.only(bottom: 12),
      borderRadius: BorderRadius.circular(22),
      shadows: [
        BoxShadow(
          color: AppColors.royalBlue.withValues(alpha: 0.08),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ],
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isCompleted
                ? AppColors.royalBlueLight.withValues(alpha: 0.5)
                : AppColors.royalBlueSoft,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            TaskCompleteButton(
              isCompleted: isCompleted,
              onPressed: onToggleComplete,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                children: [
                  _InfoChip(
                    label: title,
                    isCompleted: isCompleted,
                    isPrimary: true,
                  ),
                  const SizedBox(height: 8),
                  _InfoChip(
                    label: date,
                    isCompleted: isCompleted,
                    isPrimary: false,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Column(
              children: [
                RoundedActionButton(
                  icon: Icons.delete_outline_rounded,
                  color: AppColors.wineRedLight,
                  onPressed: onDelete,
                ),
                const SizedBox(height: 8),
                RoundedActionButton(
                  icon: Icons.edit_outlined,
                  color: AppColors.wineRed,
                  onPressed: onEdit,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.label,
    required this.isCompleted,
    required this.isPrimary,
  });

  final String label;
  final bool isCompleted;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isPrimary ? AppColors.royalBlueSoft : AppColors.wineRedSoft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontWeight: isPrimary ? FontWeight.w700 : FontWeight.w600,
          fontSize: isPrimary ? 15 : 13,
          color: isCompleted
              ? AppColors.textSecondary
              : AppColors.textPrimary,
          decoration: isCompleted && isPrimary
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),
    );
  }
}
