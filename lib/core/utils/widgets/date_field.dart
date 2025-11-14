import 'package:flutter/material.dart';

import 'package:intl/intl.dart';

class DateField extends StatefulWidget {
  const DateField({
    super.key,
    required this.label,
    required this.onDateSelected,
    this.initialDate,
  });
  final String label;
  final ValueChanged<DateTime> onDateSelected;
  final DateTime? initialDate;

  @override
  State<DateField> createState() => _DateFieldState();
}

class _DateFieldState extends State<DateField> {
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: TextEditingController(
        text: _selectedDate != null
            ? "${DateFormat('dd/MM/yyyy').format(_selectedDate!)} (${DateFormat("d 'de' MMMM 'de' y", 'es').format(_selectedDate!)})"
            : '',
      ),
      textCapitalization: TextCapitalization.sentences,
      style: TextStyle(color: Colors.white, fontSize: 12),
      readOnly: true,
      onTap: () async {
        final result = await showDatePicker(
          context: context,
          helpText: widget.label,
          initialDate: widget.initialDate ?? DateTime.now(),
          firstDate: DateTime(2000),
          lastDate: DateTime(2101),
        );
        if (result == null) return;
        setState(() {
          _selectedDate = result;
          widget.onDateSelected.call(result);
        });
      },
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(18, 239, 236, 236),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        label: Text(widget.label, style: TextStyle(fontSize: 14)),
        labelStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(color: Colors.white),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
