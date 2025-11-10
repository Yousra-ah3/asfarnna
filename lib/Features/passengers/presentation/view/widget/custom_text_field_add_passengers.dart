import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomAddPassengersTextField extends StatelessWidget {
  const CustomAddPassengersTextField({
    super.key,
    required this.hintText,
    required this.icon,
    this.keyboardType = TextInputType.text,
  });

  final String hintText;
  final IconData icon;
  final TextInputType keyboardType;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: TextFormField(
        keyboardType: keyboardType,
        textAlign: TextAlign.end,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: Styles.textStyle14.copyWith(color: kTextFieldIconColor),
          floatingLabelBehavior: FloatingLabelBehavior.always,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 20,
            horizontal: 16,
          ),
          filled: true,
          fillColor: kWhiteColor,
          prefixIcon: Icon(icon, color: kTextFieldIconColor , size: 22,),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
