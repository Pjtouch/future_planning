import 'package:flutter/material.dart';

class ShadowContainer extends StatelessWidget {
  const ShadowContainer({
    super.key,
    required this.child,
    this.borderRadius,
    this.shape = BoxShape.rectangle,
    this.shadows,
    this.margin,
    this.width,
    this.height,
  });

  final Widget child;
  final BorderRadius? borderRadius;
  final BoxShape shape;
  final List<BoxShadow>? shadows;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final resolvedShadows = shadows ??
        [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ];

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: shape == BoxShape.rectangle ? borderRadius : null,
        shape: shape,
        boxShadow: resolvedShadows,
      ),
      child: shape == BoxShape.circle
          ? ClipOval(child: child)
          : ClipRRect(
              borderRadius: borderRadius ?? BorderRadius.zero,
              child: child,
            ),
    );
  }
}

class ShadowInkButton extends StatelessWidget {
  const ShadowInkButton({
    super.key,
    required this.onTap,
    required this.decoration,
    required this.child,
    this.width,
    this.height,
    this.borderRadius,
    this.shape = BoxShape.rectangle,
    this.shadows,
  });

  final VoidCallback? onTap;
  final BoxDecoration decoration;
  final Widget child;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;
  final BoxShape shape;
  final List<BoxShadow>? shadows;

  @override
  Widget build(BuildContext context) {
    final isCircle = shape == BoxShape.circle;
    final radius = borderRadius ?? BorderRadius.circular(0);
    final shapeBorder = isCircle
        ? const CircleBorder()
        : RoundedRectangleBorder(borderRadius: radius);

    return ShadowContainer(
      width: width,
      height: height,
      borderRadius: borderRadius,
      shape: shape,
      shadows: shadows,
      child: Material(
        color: Colors.transparent,
        shape: shapeBorder,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          customBorder: shapeBorder,
          child: Ink(
            width: width,
            height: height,
            decoration: decoration.copyWith(boxShadow: const []),
            child: child,
          ),
        ),
      ),
    );
  }
}
