import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/widget/custom_container_logo.dart';
import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_text_field.dart';
import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_text_sign_or_log.dart';
import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_title_auth.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/default_button.dart';
import 'package:awesome_icons/awesome_icons.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SignupViewBody extends StatelessWidget {
  const SignupViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomContainerLogo(
            icons: Icons.arrow_back_ios,
            onPressed: () {
              GoRouter.of(context).push(AppRouter.kFirstView);
            },
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
               const CustomTextAuth(text: 'إنشاء حساب', color: Colors.black),
               const CustomTextAuth(
                  text: ' مرحبا بك ,قم يإنشاء حساب',
                  color: kSecondColor,
                ),
                const SizedBox(height: 16),
               const CustomTextField(hintText: 'الإسم الكامل', icon: Icons.person),
               const CustomTextField(
                  hintText: 'رقم الهاتف',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                ),
              const  CustomTextField(
                  hintText: 'رقم جواز السفر ',
                  icon: FontAwesomeIcons.passport,
                ),
             const   CustomTextField(
                  hintText: 'كلمة السر',
                  icon: Icons.remove_red_eye_sharp,
                ),

                const SizedBox(height: 22),
                DefaultButton(text: "تسجيل الدخول", press: () {}),
                const SizedBox(height: 22),
                CustomTextSignUpOrSignIn(
                  textOne: "  هل لديك حساب؟",
                  onTap: () {
                    GoRouter.of(context).push(AppRouter.kLoginView);
                  },
                  buttonText: ' تسجيل الدخول ',
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
