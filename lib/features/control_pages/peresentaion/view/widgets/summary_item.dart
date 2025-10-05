import 'package:dashboard/constants/font_size.dart';
import 'package:flutter/material.dart';

class SummaryItem extends StatelessWidget {
  final String role;
  final String count;
  final Color color;

  const SummaryItem(this.role, this.count, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(role,
            style: TextStyle(fontWeight: FontWeight.bold, color: color)),
        Text(count, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
