import 'package:flutter/material.dart';
import 'package:my_app/models/table_column_config.dart';

class CustomTable<T> extends StatelessWidget {
  final List<TableColumnConfig<T>> columns;
  final List<T> data;
  final void Function(T row) onRowTap;
  final double? rowHeight;
  final double horizontalPadding;
  final bool showHeader;
  final double heightFactor;
  final List<Color> colorList;

  const CustomTable({
    super.key,
    required this.columns,
    required this.data,
    required this.onRowTap,
    this.rowHeight,
    this.horizontalPadding = 3,
    this.heightFactor = 0.05,
    this.colorList = const [Colors.transparent],
    this.showHeader = true,
  });

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Column(
      children: [
        if (showHeader) _buildHeader(screenHeight, horizontalPadding),
        Expanded(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (_, index) =>
                _buildRow(data[index], index, screenHeight, horizontalPadding),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(double screenHeight, double horizontalPadding) {
    return Container(
      height: rowHeight ?? screenHeight * heightFactor,
      constraints: BoxConstraints(minHeight: 30),
      color: Colors.grey.shade200,
      child: Row(
        children: columns.map((col) {
          return Expanded(
            flex: col.flex,
            child: Container(
              // flex: col.width,
              padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
              // alignment: Alignment.centerLeft,
              child: Text(
                col.label,
                textAlign: col.textAlign,
                style: const TextStyle(
                  // fontWeight: FontWeight.bold,
                  fontFamily: "IbmPlexSans",
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildRow(
    T row,
    int index,
    double screenHeight,
    double horizontalPadding,
  ) {
    int colorIndex = index % colorList.length;
    Color backgroundColor = colorList[colorIndex];
    return Container(
      constraints: BoxConstraints(minHeight: 30),
      margin: const EdgeInsets.symmetric(vertical: 2),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(6),
      ),

      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => onRowTap(row),
          child: SizedBox(
            height: rowHeight ?? screenHeight * heightFactor,
            child: Row(
              children: columns.map((col) {
                return Expanded(
                  flex: col.flex,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: Text(
                      col.valueBuilder(row),
                      textAlign: col.textAlign,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontFamily: 'IbmPlexSans'),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
