import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomTitle extends StatelessWidget {
  const CustomTitle({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Text(
        text,
        style: Styles.textStyle14.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }
}
