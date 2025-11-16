import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomTextSignInWith extends StatelessWidget {
  const CustomTextSignInWith({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        MaterialButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
         
          onPressed: () {},

          textColor: Colors.black,

          child: const Row(
            children: [
              Icon(Icons.g_mobiledata , color: kSecondColor,),
              SizedBox(width: 9),
              Text(
                "تسجيل الدخول بإستخدام ",
                style: Styles.textStyle12,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
