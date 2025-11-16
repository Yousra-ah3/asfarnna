import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomButtonTextAddNewPassengers extends StatelessWidget {
  final bool returnToBooking;
  const CustomButtonTextAddNewPassengers({
    super.key,
    this.returnToBooking = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        GoRouter.of(context).push(AppRouter.kAddPassengersView);
      },
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
      const    Icon(Icons.add, color: kIconSettingColor),
       const   SizedBox(width: 8),
          Text(
            'إضافة مسافر',
            style: Styles.textStyle14.copyWith(color: kIconSettingColor),
          ),
        ],
      ),
    );
  }
}
