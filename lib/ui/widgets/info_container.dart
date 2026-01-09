import 'package:flutter/material.dart';
import 'package:my_app/app/my_icons.dart';

class InfoContainer extends StatelessWidget {
  final String? icon;
  final Color? color;
  final VoidCallback? onpressed;
  final dynamic sqmt;
  final String title;
  final int pcs;
  final double margin;
  const InfoContainer({
    super.key,
    required this.icon,
    required this.onpressed,
    required this.sqmt,
    required this.pcs,
    this.margin = 4,
    this.title = 'Test',
    this.color = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onpressed,
      child: Container(
        margin: EdgeInsetsGeometry.all(margin),
        height: 75,
        color: color,
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
        child: Row(
          children: [
            // Text column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 15,
                      fontFamily: 'Ovo',
                      overflow: TextOverflow.ellipsis,
                    ),
                    textAlign: TextAlign.left,
                  ),
                  Text(
                    '${sqmt.toString()} sqm',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                    textAlign: TextAlign.left,
                  ),
                  Text(
                    '${pcs.toString()} pcs',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            LayoutBuilder(
              builder: (context, constraints) {
                double iconSize = constraints.maxHeight * 0.5;
                // return Icon(icon, color: Colors.black, size: iconSize);
                return MyIcons.getIcon(
                  icon ?? "carpet",
                  width: iconSize,
                  height: iconSize,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
