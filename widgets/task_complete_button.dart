import 'package:flutter/material.dart';
import 'package:future_planning/core/theme/app_colors.dart';
import 'package:future_planning/widgets/rounded_action_button.dart';

class TaskCompleteButton extends StatelessWidget {
  const TaskCompleteButton({
    super.key,
    required this.isCompleted,
    required this.onPressed,
  });

  final bool isCompleted;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: child,
        );
      },
      child: isCompleted
          ? RoundedActionButton(
              key: const ValueKey('completed'),
              icon: Icons.done_all_rounded,
              color: AppColors.checkGreen,
              onPressed: onPressed,
            )
          : RoundedActionButton(
              key: const ValueKey('pending'),
              color: AppColors.royalBlueLight,
              outlined: true,
              borderColor: AppColors.royalBlueLight,
              onPressed: onPressed,
            ),
    );
  }
}
