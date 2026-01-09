import 'package:flutter/material.dart';

// class DatePickerField extends StatelessWidget {
//   final String label;
//   final DateTime? selectedDate;
//   final DateTime? firstDate;
//   final DateTime? lastDate;
//   final Function(DateTime) onDateSelected;

//   const DatePickerField({
//     Key? key,
//     required this.label,
//     required this.selectedDate,
//     required this.onDateSelected,
//     this.firstDate,
//     this.lastDate,
//   }) : super(key: key);

//   Future<void> _pickDate(BuildContext context) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: selectedDate ?? DateTime.now(),
//       firstDate: firstDate ?? DateTime(1900),
//       lastDate: lastDate ?? DateTime(2100),
//     );

//     if (picked != null) {
//       onDateSelected(picked);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: () => _pickDate(context),
//       child: InputDecorator(
//         decoration: InputDecoration(
//           labelText: label,
//           border: OutlineInputBorder(),
//         ),
//         child: Text(
//           selectedDate != null
//               ? "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}"
//               : 'Select Date',
//         ),
//       ),
//     );
//   }
// }
class CustomDatePicker extends StatefulWidget {
  final String label;
  final DateTime? initialDate;
  final DateTime? firstDate;
  final DateTime? lastDate;
  final Function(DateTime) onDateSelected;

  const CustomDatePicker({
    super.key,
    required this.label,
    required this.onDateSelected,
    this.initialDate,
    this.firstDate,
    this.lastDate,
  });

  @override
  _DatePickerFieldState createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<CustomDatePicker> {
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: widget.firstDate ?? DateTime(2000),
      lastDate: widget.lastDate ?? DateTime(2100),
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      widget.onDateSelected(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: _pickDate,
      child: Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          border: Border.all(),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Text(
          _selectedDate != null
              ? "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}"
              : "None",
        ),
      ),
    );
  }
}
