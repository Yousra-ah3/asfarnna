import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class PassengerInfoCard extends StatelessWidget {
  const PassengerInfoCard({
    super.key,
    required this.text,
    required this.iconData,
  });
  final String text;
  final IconData iconData;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
          decoration: BoxDecoration(
            color: kWhiteColor,
            borderRadius: BorderRadius.circular(30),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  textAlign: TextAlign.start,
                  style: Styles.textStyle14.copyWith(
                    color: kTextFieldIconColor,
                  ),
                ),
              ),

              Icon(iconData, color: kTextFieldIconColor),
            ],
          ),
        ),
     const   SizedBox(height: 16),
      ],
    );
  }
}
