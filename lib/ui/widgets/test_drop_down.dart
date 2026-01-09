import 'package:flutter/material.dart';

class ReusableDropdown<T> extends StatefulWidget {
  final List<T> items;
  final T? initialValue;
  final ValueChanged<T?>? onChanged;
  // final String Function(T) displayString;
  final String? hint;
  final InputDecoration? decoration;

  const ReusableDropdown({
    super.key,
    required this.items,
    this.initialValue,
    this.onChanged,
    // required this.displayString,
    this.hint,
    this.decoration,
  });

  @override
  ReusableDropdownState<T> createState() => ReusableDropdownState<T>();
}

class ReusableDropdownState<T> extends State<ReusableDropdown<T>> {
  T? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
  }

  // Public method to get current value
  T? get selectedValue => _selectedValue;

  // Public method to programmatically set value
  void setValue(T? value) {
    if (value != _selectedValue && widget.items.contains(value)) {
      setState(() {
        _selectedValue = value;
      });
      widget.onChanged?.call(value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: _selectedValue,
      hint: widget.hint != null ? Text(widget.hint!) : null,
      decoration:
          widget.decoration ??
          const InputDecoration(
            border: OutlineInputBorder(),
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
      items: widget.items.map((T item) {
        return DropdownMenuItem<T>(
          value: item,
          child: Text(item.toString()),
        );
      }).toList(),
      onChanged: (T? newValue) {
        setState(() {
          _selectedValue = newValue;
        });
        widget.onChanged?.call(newValue);
      },
    );
  }
}
