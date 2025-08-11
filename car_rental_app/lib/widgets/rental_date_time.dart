import 'package:flutter/material.dart';

class RentalDateColumn extends StatelessWidget {
  final String label;
  final String date;
  final String time;

  const RentalDateColumn({
    super.key,
    required this.label,
    required this.date,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          date,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        Text(time, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }
}
