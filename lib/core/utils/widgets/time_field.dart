import 'package:flutter/material.dart';

class TimeField extends StatefulWidget {
  const TimeField({
    super.key,
    required this.onTimeSelected,
    this.initialTime,
    required this.label,
  });

  final String label;
  final ValueChanged<TimeOfDay> onTimeSelected;
  final TimeOfDay? initialTime;

  @override
  State<TimeField> createState() => _TimeFieldState();
}

class _TimeFieldState extends State<TimeField> {
  TimeOfDay? _selectedTime;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: TextEditingController(
        text: _selectedTime != null ? _selectedTime!.format(context) : '',
      ),
      textCapitalization: TextCapitalization.sentences,
      style: TextStyle(color: Colors.white, fontSize: 12),
      readOnly: true,
      onTap: () async {
        final result = await showTimePicker(
          context: context,
          initialTime: widget.initialTime ?? TimeOfDay.now(),
          helpText: widget.label,
          initialEntryMode: TimePickerEntryMode.input,
          builder: (context, child) {
            return Theme(data: ThemeData.dark().copyWith(), child: child!);
          },
        );
        if (result == null) return;
        setState(() {
          _selectedTime = result;
          widget.onTimeSelected.call(result);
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
