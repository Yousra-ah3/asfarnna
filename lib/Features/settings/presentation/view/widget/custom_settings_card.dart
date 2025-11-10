import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:asfarnna/core/widget/custom_small_card.dart';
import 'package:flutter/material.dart';

class CustomSettingsCard extends StatelessWidget {
  const CustomSettingsCard({
    super.key,
    required this.text,
    required this.icon,
    this.color, this.onTap,
  });
  final void Function()? onTap;
  final String text;
  final Icon icon;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return CustomSmallCard(
      child: Column(
        children: [
          ListTile(
            leading: Icon(
              icon.icon,
              size: 20,
              color: color ?? kIconSettingColor,
            ),

            title: Text(text),
            titleTextStyle: Styles.textStyle12.copyWith(
              color: color ?? Colors.black,
            ),
            onTap: onTap,
          ),
        ],
      ),
    );
  }
}
