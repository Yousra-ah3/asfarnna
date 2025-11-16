import 'package:asfarnna/Features/splash/presentation/widget/sliding_text.dart';
import 'package:asfarnna/core/utils/app_route.dart';

import 'package:asfarnna/core/utils/assests.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slidingAnimation;
  @override
  void initState() {
    super.initState();
    initSlidingAnimation();

    navigateToHome();
  }

  @override
  void dispose() {
    super.dispose();
    animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Image.asset(AssestsData.logo1),
        //SizedBox(height: 4),
        SlidingText(slidingAnimation: slidingAnimation),
      ],
    );
  }

  void initSlidingAnimation() {
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    slidingAnimation = Tween<Offset>(
      begin: const Offset(0, 10),
      end: Offset.zero,
    ).animate(animationController);
    animationController.forward();
  }

  // void navigateToHome() {
  //   Future.delayed( const Duration(seconds: 4), () {
  //     GoRouter.of(context).push(AppRouter.kFirstView);
  //   });
  // }
  void navigateToHome() {
  Future.delayed(const Duration(seconds: 4), () {
    if (!mounted) return; // تحقق أن الـ State ما زال موجود
    GoRouter.of(context).push(AppRouter.kFirstView);
});
}
}
