import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MyIcons {
  static const Map<String, String> _iconPaths = {
    "carpet": "assets/icons/sajadah.svg",
    "blueprint": "assets/icons/blueprint.svg",
    "box": "assets/icons/box.svg",
    "loom": "assets/icons/loom.svg",
    "prayer": "assets/icons/prayer.svg",
    "cut": "assets/icons/cut.svg",
    "delivery": "assets/icons/delivery.svg",
    "scissors": "assets/icons/scissors.svg",
    "cleaning_brush": "assets/icons/cleaning-brush.svg",
    "buyer_order": "assets/icons/package.svg",
    "exported": "assets/icons/exported.svg",
    "late": "assets/icons/late.svg",
    "review": "assets/icons/review.svg",
    "dashboard": "assets/icons/dashboard.svg",
    "bell": "assets/icons/bell.svg",
    "return": "assets/icons/return.svg",
    "home": "assets/icons/home.svg",
    "search": "assets/icons/search.svg",
    "arrow_right": "assets/icons/arrow_right.svg",
    "dyeing": "assets/icons/dyeing.svg",
    "info":"assets/icons/info.svg",
  };
  static Widget getIcon(
    String name, {
    double width = 24,
    double height = 24,
    Color? color,
  }) {
    final path = _iconPaths[name];
    if (path == null) {
      return SizedBox(width: width, height: height);
    }
    return SvgPicture.asset(path, width: width, height: height);
  }
}
