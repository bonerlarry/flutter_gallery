import 'package:flutter/cupertino.dart';

class CustomButton extends StatelessWidget {
  final double width;
  final double? height;
  final double heightFactor;
  final Color backgroundColor;
  final int borderWidth;
  final double borderRadius;
  final Color borderColor;
  final VoidCallback? onPressed;
  final String title;
  final double fontSize;
  final String fontFamily;
  const CustomButton({
    super.key,
    this.width = 150,
    required this.title,
    this.height,
    this.heightFactor = 0.04,
    this.backgroundColor = const Color(0xFFffffff),
    this.borderColor = const Color(0xFF000000),
    this.borderRadius = 0,
    this.fontSize = 25,
    this.borderWidth = 1,
    this.fontFamily = "IbmPlexSans",
    this.onPressed,
  });
  @override
  Widget build(BuildContext context) {
    double contextHeight = MediaQuery.of(context).size.height;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        constraints: BoxConstraints(minHeight: 30),
        width: width,
        height: height ?? contextHeight * heightFactor,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          // color: backgroundColor,
          border: Border.all(color: borderColor, width: borderWidth.toDouble()),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Text(
          title,
          style: TextStyle(fontSize: fontSize, fontFamily: fontFamily),
        ),
      ),
    );
  }
}
