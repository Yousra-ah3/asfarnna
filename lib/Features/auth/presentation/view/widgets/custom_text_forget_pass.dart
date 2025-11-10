import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomForgetPasswordText extends StatelessWidget {
  const CustomForgetPasswordText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 180 , top: 8),
      child: InkWell(
        onTap: () {
          GoRouter.of(context).push(AppRouter.kForgetPassView);
        },
        child: Text(
          'هل نسيت كلمة السر',
          style: Styles.textStyle12.copyWith(  color: kTextFieldIconColor,)
        ),
      ),
    );
  }
}
