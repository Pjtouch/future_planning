import 'package:flutter/material.dart';
import 'package:future_planning/widgets/shadow_container.dart';

class RoundedActionButton extends StatelessWidget {
  const RoundedActionButton({
    super.key,
    this.label,
    required this.color,
    required this.onPressed,
    this.icon,
    this.iconColor = Colors.white,
    this.outlined = false,
    this.borderColor,
  }) : assert(label != null || icon != null || outlined, 'Informe label, icon ou outlined');

  final String? label;
  final Color color;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Color iconColor;
  final bool outlined;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return ShadowInkButton(
      onTap: onPressed,
      width: 40,
      height: 40,
      shape: BoxShape.circle,
      shadows: [
        BoxShadow(
          color: (outlined ? (borderColor ?? color) : color).withValues(
            alpha: outlined ? 0.2 : 0.4,
          ),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
      decoration: outlined
          ? BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              border: Border.all(
                color: borderColor ?? color,
                width: 2.5,
              ),
            )
          : BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  color,
                  Color.lerp(color, Colors.black, 0.15)!,
                ],
              ),
            ),
      child: Center(
        child: icon != null
            ? Icon(icon, color: iconColor, size: 18)
            : outlined
                ? const SizedBox.shrink()
                : Text(
                label!,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
      ),
    );
  }
}
