import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class BookingStatueTimeInfo extends StatelessWidget {
  const BookingStatueTimeInfo({
    super.key,
    required this.text,
    required this.time,
  });
  final String text;
  final String time;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 18, top: 12),
      child: Column(
        children: [
          Text(text, style: Styles.textStyle12),
          Text(time, style: Styles.textStyle12),
        ],
      ),
    );
  }
}
