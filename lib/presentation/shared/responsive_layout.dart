import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final Widget? web;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.web,
  });

  @override
  Widget build(BuildContext context) {
    return ScreenTypeLayout.builder(
      mobile: (context) => mobile,
      tablet: (context) => tablet ?? mobile,
      desktop: (context) => desktop ?? tablet ?? mobile,
      // ScreenTypeLayout doesn't have a specific 'web' builder, 
      // but we can use watchBoxConstraints or similar if needed.
      // Usually web is treated as desktop or has its own logic.
    );
  }
}
