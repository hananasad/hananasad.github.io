import 'package:flutter/material.dart';

/// Device viewport classifications matching README breakpoints.
enum DeviceType { mobile, tablet, desktop }

/// Centralized responsive breakpoint and spacing utilities.
abstract final class Responsive {
  static const double tabletBreakpoint = 600;
  static const double desktopBreakpoint = 1024;
  static const double maxContentWidth = 1160;

  static DeviceType deviceTypeOf(double width) {
    if (width >= desktopBreakpoint) return DeviceType.desktop;
    if (width >= tabletBreakpoint) return DeviceType.tablet;
    return DeviceType.mobile;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= tabletBreakpoint && width < desktopBreakpoint;
  }

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < tabletBreakpoint;

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) return 32;
    if (width >= tabletBreakpoint) return 24;
    return 16;
  }

  static double sectionVerticalPadding(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= desktopBreakpoint) return 88;
    if (width >= tabletBreakpoint) return 64;
    return 48;
  }
}

/// Constrains section content to [Responsive.maxContentWidth] with responsive padding.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.verticalPadding,
  });

  final Widget child;
  final double? verticalPadding;

  @override
  Widget build(BuildContext context) {
    final hPad = Responsive.horizontalPadding(context);
    final vPad = verticalPadding ?? Responsive.sectionVerticalPadding(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: Responsive.maxContentWidth),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
          child: child,
        ),
      ),
    );
  }
}
