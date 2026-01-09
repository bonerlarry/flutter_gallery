import 'package:flutter/widgets.dart';

class AppTab {
  final Widget icon;
  final String title;
  final Widget? activeIcon;
  // final List<String> routes;

  AppTab({
    required this.icon,
    // required this.routes,
    this.activeIcon,
    required this.title,
  });
}
