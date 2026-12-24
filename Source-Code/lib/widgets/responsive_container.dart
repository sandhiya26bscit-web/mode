import 'package:material_ui/material_ui.dart';

/// Breakpoints for adapting Rentora layouts across Android phones and tablets.
class ResponsiveBreakpoints {
  /// Material 3 Expanded breakpoint where navigation switches from bottom bar to side rail.
  static const double navigationRail = 840;

  /// Maximum readable content width on wide screens and tablets.
  static const double maxContentWidth = 820;

  static bool useNavigationRail(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= navigationRail;
}

/// Centers child content with a readable max width on tablets and landscape screens.
class ResponsiveContent extends StatelessWidget {
  const ResponsiveContent({
    super.key,
    required this.child,
    this.maxWidth = ResponsiveBreakpoints.maxContentWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
