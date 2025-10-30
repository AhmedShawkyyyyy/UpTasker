import 'package:flutter/material.dart';
import 'package:uptasker/config/theme.dart';

class SkipButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const SkipButton({
    super.key,
    required this.onPressed,
    this.text = 'SKIP',
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: AppTheme.textGrey,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
