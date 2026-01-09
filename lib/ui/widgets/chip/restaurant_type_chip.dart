// Widget to disaply a restaurant type chip

import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double number;
  const StarsChip({super.key, required this.number});


  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(
        Icons.star,
        size: 18,
      ),
      label: Text(number.toString()),
    );
  }
}