import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomTripCardTimeInfo extends StatelessWidget {
  const CustomTripCardTimeInfo({
    super.key,
    required this.text,
    required this.timeText,
  });
  final String text;
  final String timeText;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 18, top: 12),
      child: Column(
        children: [
          Text(text, style: Styles.textStyle12),
          Text(timeText, style: Styles.textStyle12),
        ],
      ),
    );
  }
}
