import 'package:flutter/material.dart';

class CustomCheckBox extends StatelessWidget {
  final String label;
  final int value;
  final int selectedValue;
  final double fontSize;
  final double borderRadius;
  final ValueChanged<int?> onChanged;

  const CustomCheckBox({
    super.key,
    required this.label,
    required this.value,
    required this.selectedValue,
    required this.onChanged,
    this.borderRadius = 0,
    this.fontSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = selectedValue == value;

    return InkWell(
      borderRadius: BorderRadius.circular(borderRadius),
      onTap: () {
        if (isSelected) {
          onChanged(null);
        } else {
          onChanged(value);
        }
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              border: Border.all(
                color: isSelected ? Colors.black : Colors.grey,
                width: 2,
              ),
              color: isSelected ? Colors.green : Colors.transparent,
            ),
            child: isSelected
                ? Icon(Icons.check, size: 16, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: fontSize)),
        ],
      ),
    );
  }
}
