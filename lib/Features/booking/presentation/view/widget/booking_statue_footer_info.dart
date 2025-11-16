import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class BookingStatueFooterInfo extends StatelessWidget {
  const BookingStatueFooterInfo({
    super.key,
    required this.text,
    required this.icon,
  });
  final String text;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: kIconSettingColor),
      const  SizedBox(width: 4),
        Text(
          text,
          style: Styles.textStyle12.copyWith(color: kIconSettingColor),
        ),
      ],
    );
  }
}