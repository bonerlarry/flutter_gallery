import 'package:flutter/material.dart';
import 'package:my_app/app/my_icons.dart';

class LateOrderContainer extends StatelessWidget {
  final String prefixIcon;
  final String title;
  final String sqm;
  final String pcs;
  final double? height;
  final double heightFactor;
  final Color color;
  final double margin;
  final void Function() onTapped;

  const LateOrderContainer({
    super.key,
    required this.prefixIcon,
    required this.title,
    required this.sqm,
    required this.pcs,
    required this.color,
    required this.onTapped,
    this.margin = 4,
    this.height,
    this.heightFactor = 0.08,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    return Container(
      constraints: BoxConstraints(minHeight: 50),
      height: height ?? screenHeight * heightFactor,
      margin: EdgeInsets.all(margin),
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          onTap: () => onTapped(),
          child: Row(
            children: [
              Expanded(child: MyIcons.getIcon(prefixIcon)),
              SizedBox(width: 10),
              Expanded(
                flex: 5,
                child: Text(
                  title,
                  style: TextStyle(fontFamily: 'Ovo', fontSize: 15),
                ),
              ),
              Expanded(flex: 3, child: Text(sqm)),
              Expanded(flex: 2, child: Text(pcs)),
              Expanded(
                flex: 1,
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white
                  ),
                  child: MyIcons.getIcon("arrow_right"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
