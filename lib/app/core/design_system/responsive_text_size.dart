import  'package:flutter/material.dart';

class ResponsiveTextSize {
  static double getResponsiveFontSize(BuildContext context, double baseFontSize) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    if (screenWidth < 600) {
      return baseFontSize * 0.9; // Small screens
    } else if (screenWidth < 900) {
      return baseFontSize; // Medium screens
    } else {
      return baseFontSize * 1.1; // Large screens
    }
  }
  
  static double getResponsivePadding(BuildContext context, double basePadding) {
    final screenWidth = MediaQuery.of(context).size.width;
    
    if (screenWidth < 600) {
      return basePadding * 0.8; // Small screens
    } else if (screenWidth < 900) {
      return basePadding; // Medium screens
    } else {
      return basePadding * 1.2; // Large screens
    }
  }
}
