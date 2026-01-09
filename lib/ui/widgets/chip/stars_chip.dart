// Widget to disaply a restaurant stars chip
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double rate;

  const StarsChip(this.rate, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(rate.toStringAsFixed(1)),

      avatar: const Icon(Icons.star, size: 16),
    );
  }
}
