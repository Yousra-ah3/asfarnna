import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class TripBookingDetailes extends StatelessWidget {
  const TripBookingDetailes({
    super.key,
    required this.title,
    required this.subTitle,
    this.subTitleColor = Colors.black,
  });
  final String title;
  final String subTitle;
  final Color? subTitleColor;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Styles.textStyle14.copyWith(color: kIconSettingColor),
            ),
            Text(
              subTitle,
              style: Styles.textStyle14.copyWith(color: subTitleColor),
            ),
          ],
        ),
     const   Divider(height: 38, color: Colors.grey, thickness: 1),
      ],
    );
  }
}
