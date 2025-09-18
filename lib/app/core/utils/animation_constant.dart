import  'package:flutter/material.dart';

class AnimationConstants {
  static const Duration shortDuration = Duration(milliseconds: 200);
  static const Duration mediumDuration = Duration(milliseconds: 300);
  static const Duration longDuration = Duration(milliseconds: 500);
  
  static const Curve defaultCurve = Curves.easeInOut;
  static const Curve bounceCurve = Curves.bounceOut;
  static const Curve elasticCurve = Curves.elasticOut;
  
  static const double defaultScale = 1.0;
  static const double hoverScale = 1.05;
  static const double pressedScale = 0.95;
}
