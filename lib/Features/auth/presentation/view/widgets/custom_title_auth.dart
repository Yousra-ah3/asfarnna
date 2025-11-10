
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomTextAuth extends StatelessWidget {
  const CustomTextAuth({super.key, required this.text, required this.color});
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
     padding: const EdgeInsets.only( bottom: 6),
      child: Text(
        text,
        style:Styles.textStyle16.copyWith(color: color)
      ),
    );
  }
}
