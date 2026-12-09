import 'package:flutter/widgets.dart';

enum ScreenSize { mobile, tablet, desktop }

/// mobile < 600, tablet 600–1024, desktop > 1024 (project rule).
abstract final class Breakpoints {
  static const double tablet = 600;
  static const double desktop = 1024;

  /// Content wider than this gets a two-column layout.
  static const double twoPane = 680;

  /// Widest the main content area grows on desktop.
  static const double maxContentWidth = 1200;

  static ScreenSize forWidth(double width) {
    if (width < tablet) return ScreenSize.mobile;
    if (width <= desktop) return ScreenSize.tablet;
    return ScreenSize.desktop;
  }

  static ScreenSize of(BuildContext context) =>
      forWidth(MediaQuery.sizeOf(context).width);

  static double pagePadding(BuildContext context) =>
      of(context) == ScreenSize.mobile ? 20 : 32;
}
