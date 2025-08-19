import 'package:flutter/material.dart';

class SiparButton extends StatelessWidget {
  const SiparButton({
    super.key,
    this.color,
    required this.onTap,
    required this.title,
    this.textStyle,
  });

  final Color? color;
  final String title;
  final Function() onTap;
  final TextStyle? textStyle;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.symmetric(vertical: 12),
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: color ?? Colors.blue[500],
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: textStyle ??
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 16,
              ),
        ),
      ),
    );
  }
}
