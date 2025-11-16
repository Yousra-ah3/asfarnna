import 'package:asfarnna/Features/home/presentation/view/widget/available_trip_card.dart';
import 'package:asfarnna/Features/home/presentation/view/widget/custom_search_bus_widget.dart';
import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/widget/custom_container_logo.dart';
import 'package:asfarnna/core/widget/custom_title.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeViewBody extends StatelessWidget {
  const HomeViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CustomContainerLogo(
            icons: Icons.notifications,
            onPressed: () =>
                GoRouter.of(context).push(AppRouter.kNotificationView),
            alignment: AlignmentGeometry.topLeft,
          ),
          Transform.translate(
            offset: const Offset(0, -28),
            child:const CustomSearchBusWidget(),
          ),
        const  Padding(
            padding: EdgeInsetsGeometry.only(left: 210),
            child: CustomTitle(text: 'الرحلات المتاحة'),
          ),
       const   SizedBox(height: 12),
          const AvailableTripCard(),
       const   SizedBox(height: 10),
        ],
      ),
    );
  }
}
