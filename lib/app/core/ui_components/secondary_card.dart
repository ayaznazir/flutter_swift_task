import  'package:flutter/material.dart';
import  '../design_system/app_color_scheme.dart';
import  '../utils/size_utils.dart';

class SecondaryCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;

  const SecondaryCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.elevation,
    this.backgroundColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? const EdgeInsets.all(AppConstants.smallPadding),
      decoration: BoxDecoration(
        color: backgroundColor ?? Theme.of(context).cardColor.withValues(alpha: 0.5),
        borderRadius: borderRadius ?? BorderRadius.circular(AppConstants.borderRadius),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.2),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.05),
            blurRadius: elevation ?? 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppConstants.smallPadding),
        child: child,
      ),
    );
  }
}
