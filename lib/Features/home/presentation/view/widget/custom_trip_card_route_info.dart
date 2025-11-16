import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:awesome_icons/awesome_icons.dart';
import 'package:flutter/material.dart';

class CustomTripCardRouteInfo extends StatelessWidget {
  const CustomTripCardRouteInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
         Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Icon(FontAwesomeIcons.bus, size: 26 ,color: kPrimaryColor,),
        ),
        Text('صنعاء', style: Styles.textStyle12),
         SizedBox(width: 12),
         Icon(Icons.arrow_right_alt, size: 32),
         SizedBox(width: 12),
        Text('جدة', style: Styles.textStyle12),
      ],
    );
  }
}
