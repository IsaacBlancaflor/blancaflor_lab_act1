import 'package:flutter/material.dart';
import '../constants.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon ?? Icons.person_add_alt_1),
      label: Text(label),
      style: FilledButton.styleFrom(
        backgroundColor: FB_PRIMARY,
        foregroundColor: Colors.white,
      ),
    );
  }
}
