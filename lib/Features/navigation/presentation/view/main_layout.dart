import 'package:asfarnna/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:asfarnna/Features/home/presentation/view/widget/home_view_body.dart';
import 'package:asfarnna/Features/passengers/presentation/view/passengers_view.dart';
import 'package:asfarnna/Features/booking/presentation/view/booking_status_view.dart';
import 'package:asfarnna/Features/settings/presentation/view/settings_view.dart';
import 'package:asfarnna/Features/navigation/presentation/manager/cubit/nav_cubit.dart';
import 'package:asfarnna/Features/navigation/presentation/view/navigation_bar_item.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key});

  // الصفحات الرئيسية
  final List<Widget> pages = const [
    HomeViewBody(),
    PassengersView(),
    BookingStatusView(),
    SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavCubit, int>(
      builder: (context, currentIndex) {
        return Scaffold(
          backgroundColor: kBackgroundColor,

          body: pages[currentIndex],

          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: NavigationBarItem(currentIndex: currentIndex),
          ),
        );
      },
    );
  }
}
