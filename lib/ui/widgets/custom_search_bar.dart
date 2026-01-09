import 'package:flutter/material.dart';
import 'package:my_app/app/my_icons.dart';

class CustomSearchBar extends StatelessWidget {
  final double? height;
  final double heightFactor;
  final String placeHolder;
  final double borderRadius;
  final Color backgroundColor;
  final void Function(dynamic value) onSearch;

  const CustomSearchBar({
    super.key,
    this.height,
    this.heightFactor = 0.055,
    this.placeHolder = 'Search',
    this.backgroundColor = const Color(0xffd9d9d9),
    required this.onSearch,
    this.borderRadius = 4,
  });

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      alignment: Alignment.center,
      constraints: BoxConstraints(minHeight: 30),
      height: height ?? screenHeight * heightFactor,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: backgroundColor,
      ),
      padding: EdgeInsets.all(8),
      child: TextField(
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: placeHolder,
          hintStyle: TextStyle(fontWeight: FontWeight.normal, fontSize: 14),
          border: InputBorder.none,
          suffixIcon: MyIcons.getIcon("search"),
        ),
        onSubmitted: onSearch,
      ),
    );
  }
}
