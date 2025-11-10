import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:awesome_icons/awesome_icons.dart';
import 'package:flutter/material.dart';

class BookingStatueRouterInfo extends StatelessWidget {
  const BookingStatueRouterInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Icon(FontAwesomeIcons.bus, size: 28 , color: kPrimaryColor,),
        ),
        Text('صنعاء', style: Styles.textStyle12),
        const SizedBox(width: 12),
        const Icon(Icons.arrow_right_alt, size: 32),
        const SizedBox(width: 12),
        Text('جدة', style: Styles.textStyle12),
      ],
    );
  }
}