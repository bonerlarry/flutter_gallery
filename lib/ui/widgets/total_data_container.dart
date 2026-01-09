import 'package:flutter/material.dart';
import 'package:my_app/models/column_definition.dart';

class TotalDataContainer extends StatelessWidget {
  final Map<String, dynamic> data;
  final double? height;
  final double heightFactor;
  final double horizontalPadding;
  // final Map<String, int> columnWidthInfo;
  final List<ColumnDefinition> columnDefinitions;

  const TotalDataContainer({
    super.key,
    required this.data,
    this.height,
    this.heightFactor = 0.05,
    this.horizontalPadding = 12,
    required this.columnDefinitions,
  });
  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      constraints: BoxConstraints(minHeight: 35),
      height: height ?? screenHeight * heightFactor,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: Color(0xffececec),
      ),
      child: Row(
        children: [
          // Expanded(child: Text("Total")),
          ...columnDefinitions.map((key) {
            return Expanded(
              flex: key.flex,
              child: Text(
                textAlign: key.textAlign,
                // overflow: TextOverflow.ellipsis,
                data.containsKey(key.key) ? "${data[key.key]}" : key.label,
              ),
            );
          }),
        ],
      ),
    );
  }
}
