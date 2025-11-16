import 'package:asfarnna/constant.dart';
import 'package:flutter/material.dart';

class CustomTextFirstView extends StatelessWidget {
  const CustomTextFirstView({super.key});

  @override
  Widget build(BuildContext context) {
    return  const Align(
      alignment: Alignment.centerRight, // يضع النص على الجهة اليمنى
      child: Text(
        "أهلاً بك في تطبيق أسفارنا\nالرجاء تسجيل الدخول أو إنشاء حساب إذا لم يكن لديك حساب",
        textAlign: TextAlign.right,
        style:  TextStyle(
          fontFamily: kAlmarai,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          color: Colors.black,
          height: 1.6,
        ),
      ),
    );
  }
}
