// Widget to disaply a restaurant stars chip

import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  final String type;
  final Color color;
  const RestaurantTypeChip({super.key, required this.type, required this.color});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(type),
      backgroundColor: color,
    );
  }
}