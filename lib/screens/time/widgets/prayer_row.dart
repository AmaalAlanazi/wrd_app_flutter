import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

// A widget that displays a row containing the prayer name and its time.
// It is used inside the prayer times list to show each prayer.

Widget prayerRow(String name, DateTime time) {
  return Container(
    margin: const EdgeInsets.symmetric(vertical: 8),
    padding: const EdgeInsets.all(16),

    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      color: Colors.white.withAlpha(38),
    ),

    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(name, style: const TextStyle(fontSize: 16)),

        Text(
          time.toString().substring(11, 16),
          style: const TextStyle(fontSize: 16),
        ),
      ],
    ),
  );
}
