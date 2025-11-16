import 'package:asfarnna/Features/auth/presentation/view/widgets/signup_view_body.dart';
import 'package:flutter/material.dart';

class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
          backgroundColor: Colors.white,
      body: SignupViewBody());
  }
}
