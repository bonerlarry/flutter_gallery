// Used for showing total data widget.

import 'package:flutter/material.dart';

class ColumnDefinition {
  final String key;
  final int flex;
  final String label;
  final TextAlign? textAlign;
  ColumnDefinition({
    required this.key,
    required this.flex,
    this.label = '',
    this.textAlign,
  });
}
