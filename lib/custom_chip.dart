import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget customChip({
  required String title,
  bool isSelected = false,
}) {
  return Container(
    margin: const EdgeInsets.only(left: 12),

    padding: const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 8,
    ),

    decoration: BoxDecoration(
      color: isSelected
          ? Color(0xff0E3427)
          : const Color(0xff0E3427),

      borderRadius: BorderRadius.circular(20),
    ),

    child: Text(
      title,
      style: TextStyle(
        color: isSelected
            ? Colors.white
            : Colors.grey,
        fontSize: 12
      ),
    ),
  );
}