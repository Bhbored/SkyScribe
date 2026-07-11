import 'package:flutter/material.dart';

extension AppSizes on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;
  EdgeInsets get viewInsets => MediaQuery.of(this).viewInsets;
  EdgeInsets get viewPadding => MediaQuery.of(this).viewPadding;

  bool get isMobile => screenWidth < screenHeight;
  bool get isTablet => screenWidth >= screenHeight;

  double get spacingXs => screenWidth * 0.01;
  double get spacingSm => screenWidth * 0.02;
  double get spacingMd => screenWidth * 0.04;
  double get spacingLg => screenWidth * 0.06;
  double get spacingXl => screenWidth * 0.08;
  double get containerMargin => screenWidth * 0.04;
  double get gutter => screenWidth * 0.03;

  double get radiusSm => screenWidth * 0.01;
  double get radiusDefault => screenWidth * 0.02;
  double get radiusMd => screenWidth * 0.03;
  double get radiusLg => screenWidth * 0.04;
  double get radiusXl => screenWidth * 0.06;
  double get radiusFull => screenHeight;
}
