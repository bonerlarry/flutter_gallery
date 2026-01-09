// Used to control the column width, value to show and its corresponding label.
import 'package:flutter/material.dart';

class TableColumnConfig<T> {
  final String label;
  final String Function(T row) valueBuilder;
  final int flex;
  final String? valueKey;
  final TextAlign? textAlign;

  TableColumnConfig({
    required this.label,
    required this.valueBuilder,
    this.textAlign,
    this.valueKey,
    this.flex = 1,
  });
}
