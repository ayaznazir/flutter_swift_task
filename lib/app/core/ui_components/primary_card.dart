import  'package:flutter/material.dart';
import  '../design_system/app_color_scheme.dart';
import  '../utils/size_utils.dart';

class PrimaryCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;

  const PrimaryCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.elevation,
    this.backgroundColor,
    this.borderRadius,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Widget cardContent = Container(
      margin: margin ?? const EdgeInsets.all(AppConstants.defaultPadding),
      decoration: BoxDecoration(
        color: backgroundColor ?? Theme.of(context).cardColor,
        borderRadius: borderRadius ?? BorderRadius.circular(AppConstants.borderRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.1),
            blurRadius: elevation ?? 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(AppConstants.defaultPadding),
        child: child,
      ),
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: borderRadius ?? BorderRadius.circular(AppConstants.borderRadius),
        child: cardContent,
      );
    }

    return cardContent;
  }
}

class PrimaryCardWithImage extends StatelessWidget {
  final String? imageUrl;
  final Widget child;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final double? elevation;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final double? imageHeight;
  final BoxFit imageFit;
  final Widget? imagePlaceholder;
  final Widget? imageErrorWidget;
  
  const PrimaryCardWithImage({
    super.key,
    this.imageUrl,
    required this.child,
    this.padding,
    this.margin,
    this.elevation,
    this.backgroundColor,
    this.borderRadius,
    this.onTap,
    this.imageHeight,
    this.imageFit = BoxFit.cover,
    this.imagePlaceholder,
    this.imageErrorWidget,
  });
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return PrimaryCard(
      padding: EdgeInsets.zero,
      margin: margin,
      elevation: elevation,
      backgroundColor: backgroundColor,
      borderRadius: borderRadius,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (imageUrl != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.only(
                topLeft: (borderRadius ?? BorderRadius.circular(AppConstants.borderRadius)).topLeft,
                topRight: (borderRadius ?? BorderRadius.circular(AppConstants.borderRadius)).topRight,
              ),
              child: Container(
                height: imageHeight ?? AppConstants.largeImageSize,
                width: double.infinity,
                color: isDark ? AppColors.gray800 : AppColors.gray100,
                child: imageUrl!.isNotEmpty
                  ? Image.network(
                      imageUrl!,
                      fit: imageFit,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Center(
                          child: CircularProgressIndicator(
                            value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.primary,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return imageErrorWidget ?? 
                          Icon(
                            Icons.image_not_supported,
                            color: AppColors.textTertiaryLight,
                            size: AppConstants.largeIcon,
                          );
                      },
                    )
                  : imagePlaceholder ?? 
                    Icon(
                      Icons.image,
                      color: AppColors.textTertiaryLight,
                      size: AppConstants.largeIcon,
                    ),
              ),
            ),
          ],
          Padding(
            padding: padding ?? const EdgeInsets.all(AppConstants.defaultPadding),
            child: child,
          ),
        ],
      ),
    );
  }
}
