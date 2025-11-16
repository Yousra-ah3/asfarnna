import 'package:asfarnna/Features/settings/presentation/view/widget/settings_view_body.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(text: 'الإعدادات'),
      backgroundColor: kBackgroundColor,
      body: SettingsViewBody(),
    );
  }
}
