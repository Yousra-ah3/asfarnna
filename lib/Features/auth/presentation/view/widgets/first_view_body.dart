import 'package:asfarnna/core/widget/custom_container_logo.dart';




import 'package:asfarnna/Features/auth/presentation/view/widgets/custom_text_first_view.dart';
import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FirstViewBody extends StatelessWidget {
  const FirstViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomContainerLogo(),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 34, horizontal: 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
      
              const CustomTextFirstView(),
              const SizedBox(height: 90),
              DefaultButton(
                text: "تسجيل الدخول",
                press: () {
                  GoRouter.of(context).push(AppRouter.kLoginView);
                },
              ),
              const SizedBox(height: 14),
              DefaultButton(
                text: "إنشاء حساب",
                
                
                press: () {
                  GoRouter.of(context).push(AppRouter.kSignUpView);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
