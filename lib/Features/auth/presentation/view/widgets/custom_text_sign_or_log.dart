import 'package:asfarnna/constant.dart';
import 'package:flutter/material.dart';

class CustomTextSignUpOrSignIn extends StatelessWidget {
  const CustomTextSignUpOrSignIn({super.key, required this.buttonText, required this.textOne, required this.onTap});
 final String buttonText;
  final String textOne;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
  return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
         InkWell(
          onTap: onTap,
          child: Text(
            buttonText,
            style: const TextStyle(
                color:Colors.red, fontWeight: FontWeight.bold , fontFamily: kAlmarai),
          ),
        ),
        Text(textOne , style:const TextStyle(fontFamily: kAlmarai , ),),
       
      ],
    );
  }
}
