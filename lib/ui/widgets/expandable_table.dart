import 'package:flutter/material.dart';
import 'package:my_app/models/table_column_config.dart';

class DynamicExpandableTable extends StatefulWidget {
  final List<dynamic> data;
  final void Function(dynamic value) onListTapped;
  final String detailKey;
  final double innerHorizontalPadding;
  final double outerHorizontalPadding;
  final List<TableColumnConfig> outerColumns;
  final List<TableColumnConfig> innerColumns;
  final List<Color> colorList;
  const DynamicExpandableTable({
    super.key,
    required this.data,
    required this.onListTapped,
    required this.detailKey,
    required this.outerColumns,
    required this.innerColumns,
    this.innerHorizontalPadding = 12,
    this.outerHorizontalPadding = 12,
    this.colorList = const [
      Color(0xffd9d9e4),
      Color(0xffdfd9e4),
      Color(0xffd9dfe4),
      Color(0xffd9e4d9),
      Color(0xffe4e4d9),
    ],
  });
  @override
  _DynamicExpandableTableState createState() => _DynamicExpandableTableState();
}

class _DynamicExpandableTableState extends State<DynamicExpandableTable> {
  int? expandedIndex;
  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) {
      return const Center(child: Text("No data to show."));
    }
    return Column(
      children: [
        //? Outer heading
        Container(
          margin: EdgeInsets.symmetric(vertical: 2),
          padding: EdgeInsets.symmetric(
            horizontal: widget.outerHorizontalPadding,
          ),
          constraints: BoxConstraints(minHeight: 40),
          color: Color(0xfff0f0f0),
          child: Row(
            children: [
              ...widget.outerColumns.map(
                (col) => Expanded(
                  flex: col.flex,
                  child: Text(
                    textAlign: col.textAlign,
                    col.label,
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                      fontFamily: 'IbmPlexSans',
                    ),
                    overflow: TextOverflow.clip,
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            children: [
              //? Data Rows
              ...widget.data.asMap().entries.map<Widget>((entry) {
                final index = entry.key;
                final item = entry.value;
                final colorIndex = index % widget.colorList.length;
                final backgroundColor = widget.colorList[colorIndex];
                return Container(
                  margin: EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    color: backgroundColor,
                  ),
                  child: Column(
                    children: [
                      Theme(
                        data: Theme.of(
                          context,
                        ).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                          showTrailingIcon: false,
                          trailing: null,
                          tilePadding: EdgeInsets.symmetric(
                            horizontal: widget.outerHorizontalPadding,
                          ),
                          dense: true,
                          title: Row(
                            children: [
                              ...widget.outerColumns.map(
                                (col) => Expanded(
                                  flex: col.flex,
                                  child: Text(
                                    textAlign: col.textAlign,
                                    col.valueBuilder(item),
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'IbmPlexSans',
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          children: [
                            if (item[widget.detailKey] != null &&
                                item[widget.detailKey].isNotEmpty)
                              _buildInnerTable(
                                context,
                                item[widget.detailKey],
                                widget.onListTapped,
                              ),
                          ],
                        ),
                      ),
                      Row(
                        children: [
                          Spacer(),
                          Container(
                            width: 58,
                            height: 3,
                            margin: EdgeInsets.only(bottom: 2, top: 0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          Spacer(),
                        ],
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInnerTable(
    BuildContext context,
    List<dynamic> details,
    void Function(dynamic value) onListTapped,
  ) {
    return Column(
      // border: TableBorder.all(color: Colors.grey),
      // columnWidths: columnWidth,
      children: [
        //? Inner Heading
        Container(
          height: 35,
          padding: EdgeInsets.symmetric(
            horizontal: widget.innerHorizontalPadding,
            vertical: 3,
          ),
          color: Colors.grey.shade200,
          child: Row(
            children: widget.innerColumns.map((col) {
              return Expanded(
                flex: col.flex,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  alignment: Alignment.centerLeft,
                  child: Text(
                    col.label,
                    style: TextStyle(fontFamily: 'IbmPlexSans', fontSize: 12),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        // //? Inner table's data
        ...details.map((data) {
          return Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => onListTapped(data),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: widget.innerHorizontalPadding,
                  vertical: 1,
                ),
                height: 35,
                child: Row(
                  children: widget.innerColumns.map((col) {
                    return Expanded(
                      flex: col.flex,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            col.valueBuilder(data),
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontFamily: 'IbmPlexSans',
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
