import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_text_signin_with.dart';
import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/widget/custom_container_logo.dart';
import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_text_field.dart';
import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_text_forget_pass.dart';

import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_text_sign_or_log.dart';
import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_title_auth.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginViewBody extends StatelessWidget {
  const LoginViewBody({super.key});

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
          const SizedBox(height: 36),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              children: [
              const  CustomTextAuth(text: "تسجيل الدخول ", color: Colors.black),
              const  CustomTextAuth(
                  text: "مرحبا بك , قم بتسجيل الدخول",
                  color: kSecondColor,
                ),
                const SizedBox(height: 30),
             const   CustomTextField(hintText: "رقم الهاتف", icon: Icons.phone),
                const SizedBox(height: 12),
            const    CustomTextField(
                  hintText: 'كلمة السر',
                  icon: Icons.remove_red_eye_sharp,
                  keyboardType: TextInputType.emailAddress,
                ),
             const   CustomForgetPasswordText(),

                const SizedBox(height: 18),
                DefaultButton(
                  text: "تسجيل الدخول",
                  press: () {
                    GoRouter.of(context).push(AppRouter.kHomeView);
                  },
                ),
                const SizedBox(height: 22),
                CustomTextSignUpOrSignIn(
                  textOne: "  هل لديك حساب؟",
                  onTap: () {
                    GoRouter.of(context).push(AppRouter.kSignUpView);
                  },
                  buttonText: "إنشاء حساب",
                ),
             const   CustomTextSignInWith(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
