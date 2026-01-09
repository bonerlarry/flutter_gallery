import 'package:flutter/material.dart';

class DropDown<T> extends StatefulWidget {
  final List<T> items;
  final ValueChanged<T?> onChanged;
  final T? value;
  final double? height;
  final double heightFactor;

  const DropDown({
    super.key,
    required this.items,
    required this.onChanged,
    this.height,
    this.heightFactor = 0.04,
    this.value,
  });
  @override
  DropDownState createState() => DropDownState();
}

class DropDownState<T> extends State<DropDown<T>> {
  // T? selectedItem;

  // void onItemChanged(T? value) {
  //   if (value != selectedItem && widget.items.contains(value)) {
  //     setState(() {
  //       selectedItem = value;
  //     });
  //     widget.onChanged(value);
  //   }
  // }

  @override
  void initState() {
    super.initState();
    // selectedItem = widget.value;
  }

  // T? get selectedValue => selectedItem;

  // void setValue(T? value) {
  //   if (value != selectedItem && widget.items.contains(value)) {
  //     setState(() {
  //       selectedItem = value;
  //     });
  //     widget.onChanged.call(value);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Container(
      constraints: BoxConstraints(minHeight: 30),
      height: widget.height ?? screenHeight * widget.heightFactor,
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.black),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          dropdownColor: Color(0xffc3c3c3),
          isExpanded: true,
          // value: selectedItem,
          value: widget.value,
          items: widget.items.map((T item) {
            return DropdownMenuItem<T>(
              value: item,
              child: SizedBox(
                child: Text(
                  item.toString(),
                  style: TextStyle(fontFamily: 'IbmPlexSans'),
                ),
              ),
            );
          }).toList(),
          // onChanged: onItemChanged,
          onChanged: (T? value) {
            widget.onChanged(value);
          },
        ),
      ),
    );
  }
}
