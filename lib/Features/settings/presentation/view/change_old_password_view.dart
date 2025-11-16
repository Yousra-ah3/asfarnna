import 'package:asfarnna/Features/settings/presentation/view/widget/change_old_password_view_body.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChangeOldPasswordView extends StatelessWidget {
  const ChangeOldPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: CustomAppBar(
        text: 'كلمة السر',
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon:const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body:const ChangeOldPasswordViewBody(),
    );
  }
}
