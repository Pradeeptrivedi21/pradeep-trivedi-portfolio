import 'package:flutter/widgets.dart';

/// Responsive breakpoints for the portfolio.
/// - Mobile: < 600px
/// - Tablet: 600px – 1023px
/// - Desktop: >= 1024px
abstract final class AppBreakpoints {
  static const double mobileMax = 599.99;
  static const double tabletMin = 600.0;
  static const double tabletMax = 1023.99;
  static const double desktopMin = 1024.0;
  static const double maxContentWidth = 1200.0;
}

enum DeviceScreenType { mobile, tablet, desktop }

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;

  bool get isMobile => screenWidth < AppBreakpoints.tabletMin;

  bool get isTablet =>
      screenWidth >= AppBreakpoints.tabletMin &&
      screenWidth < AppBreakpoints.desktopMin;

  bool get isDesktop => screenWidth >= AppBreakpoints.desktopMin;

  DeviceScreenType get screenType {
    if (isDesktop) return DeviceScreenType.desktop;
    if (isTablet) return DeviceScreenType.tablet;
    return DeviceScreenType.mobile;
  }

  double get horizontalPadding {
    if (isDesktop) return 48.0;
    if (isTablet) return 32.0;
    return 20.0;
  }
}
