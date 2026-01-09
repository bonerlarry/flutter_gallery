import 'package:flutter/material.dart';
import 'package:my_app/app/my_icons.dart';

class ActiveOrders extends StatelessWidget {
  final String icon;
  final String totalSqm;
  final String totalPcs;
  final double margin;
  const ActiveOrders({
    super.key,
    required this.icon,
    required this.totalPcs,
    required this.totalSqm,
    this.margin = 7,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsGeometry.all(8),
      margin: EdgeInsets.symmetric(vertical: margin),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Color(0xFFf0f0f0),
      ),
      height: 50,
      // color: Color(0xFFf0f0f0),
      child: Row(
        children: [
          Row(
            spacing: 10,
            children: [
              Container(
                height: 48,
                width: 48,
                padding: EdgeInsets.all(1),
                decoration: BoxDecoration(
                  color: Color(0xFFdfdfdf),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: MyIcons.getIcon(icon.toString(), color: Colors.black),
              ),
              Text(
                "Active Orders",
                style: TextStyle(fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          Spacer(),
          Row(
            spacing: 10,
            children: [
              Text(
                '$totalSqm sqm',
                style: TextStyle(
                  fontWeight: FontWeight.w300,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '$totalPcs pcs',
                style: TextStyle(
                  fontWeight: FontWeight.w300,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
