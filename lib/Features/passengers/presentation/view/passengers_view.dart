import 'package:asfarnna/Features/passengers/presentation/view/widget/passengers_view_body.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';

class PassengersView extends StatelessWidget {
  const PassengersView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: CustomAppBar(text: 'المسافرين',),
      body: PassengersViewBody(),
    );
  }
}
