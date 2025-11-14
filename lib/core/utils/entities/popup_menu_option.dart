import 'package:flutter/material.dart';

class PopupMenuOption {
  final String text;
  final VoidCallback onTap;
  final IconData icon;

  PopupMenuOption({required this.text, required this.onTap, required this.icon});
}
