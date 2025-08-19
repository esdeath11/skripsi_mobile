import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SiparGrid extends StatelessWidget {
  const SiparGrid({
    super.key,
    required this.child,
    required this.onTap,
  });

  final Widget child;
  final Function() onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Expanded(
              child: child,
            ),
            const SizedBox(width: 12),
            Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.grey[600],
            ),
          ],
        ),
      ),
    );
  }
}
