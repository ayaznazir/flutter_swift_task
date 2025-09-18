import  'package:flutter/material.dart';
import  'package:shimmer/shimmer.dart';

import  '../../../core/design_system/app_color_scheme.dart';
import  '../../../core/utils/size_utils.dart';


class ProductShimmer extends StatelessWidget {
  const ProductShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.dividerLight,
      highlightColor: AppColors.surfaceLight,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.dividerLight,
              borderRadius: BorderRadius.circular(AppConstants.borderRadius),
            ),
          ),
          
          const SizedBox(height: AppConstants.defaultPadding),
          
          // Title placeholder
          Container(
            width: double.infinity,
            height: 16,
            decoration: BoxDecoration(
              color: AppColors.dividerLight,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          
          const SizedBox(height: AppConstants.smallPadding),
          
          // Second title line placeholder
          Container(
            width: 120,
            height: 16,
            decoration: BoxDecoration(
              color: AppColors.dividerLight,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          
          const SizedBox(height: AppConstants.smallPadding),
          
          // Price placeholder
          Container(
            width: 80,
            height: 20,
            decoration: BoxDecoration(
              color: AppColors.dividerLight,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          
          const SizedBox(height: AppConstants.smallPadding),
          
          // Category placeholder
          Container(
            width: 60,
            height: 16,
            decoration: BoxDecoration(
              color: AppColors.dividerLight,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
