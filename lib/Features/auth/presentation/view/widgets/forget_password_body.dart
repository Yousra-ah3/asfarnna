import 'package:asfarnna/core/widget/custom_container_logo.dart';
import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_text_field.dart';
import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_title_auth.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordBody extends StatelessWidget {
  const ForgetPasswordBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomContainerLogo(
          icons: Icons.arrow_back_ios,
          onPressed: () {
            GoRouter.of(context).pop();
          },
        ),
        const SizedBox(height: 42),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24 , vertical: 8),
          child: SingleChildScrollView(
            child: Column(
              children: [
              const  CustomTextAuth(text:"التأكد من رقم الهاتف", color: Colors.black),
            const    CustomTextAuth(
                  text: "الرجاء إعادة إدخال رقم الهاتف للتأكد من صحته",
                  color: kSecondColor,
                ),
                const SizedBox(height: 32),
              const  CustomTextField(hintText: "رقم الهاتف", icon: Icons.phone),
                    
                
                const SizedBox(height: 28),
                DefaultButton(text:"التحقق", press: () {}),
                    
             
              ],
            ),
          ),
        ),
      ],
    );
  }
}

  