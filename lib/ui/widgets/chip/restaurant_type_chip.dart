// Widget to disaply a restaurant type chip
import 'package:flutter/material.dart';

import '../../../models/restaurant_type.dart';

class RestaurantTypeChip extends StatelessWidget {
  final RestaurantType type;

  const RestaurantTypeChip(this.type, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(type.name.toUpperCase()));
  }
}
