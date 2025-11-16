import 'package:asfarnna/Features/home/presentation/view/widget/home_view_body.dart';
import 'package:asfarnna/constant.dart';

import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(backgroundColor: kBackgroundColor, body: HomeViewBody());
  }
}
