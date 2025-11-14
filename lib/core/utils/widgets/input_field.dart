import 'package:flutter/material.dart';

class InputField extends StatelessWidget {
  const InputField({
    super.key,
    required this.onChanged,
    required this.color,
    required this.label,
    this.initialValue,
  });

  final ValueChanged<String> onChanged;
  final Color color;
  final String label;
  final String? initialValue;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      textCapitalization: TextCapitalization.sentences,
      onChanged: onChanged,
      style: TextStyle(color: color, fontSize: 14),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color.fromARGB(18, 239, 236, 236),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 25),
        label: Text(label, style: TextStyle(fontSize: 14)),
        labelStyle: TextStyle(color: color),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(color: color),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(color: color),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
          borderSide: BorderSide(color: color),
        ),
      ),
    );
  }
}
