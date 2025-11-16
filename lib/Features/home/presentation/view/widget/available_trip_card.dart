import 'package:asfarnna/Features/home/presentation/view/widget/custom_trip_card_header.dart';
import 'package:asfarnna/Features/home/presentation/view/widget/custom_trip_card_route_info.dart';
import 'package:asfarnna/Features/home/presentation/view/widget/custom_trip_card_time_info.dart';
import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/widget/custom_detailes_card.dart';
import 'package:asfarnna/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AvailableTripCard extends StatelessWidget {
  const AvailableTripCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomDetailesCard(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
         const   CustomTripCardHeader(),
          const  CustomTripCardRouteInfo(),

          const  Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomTripCardTimeInfo(text: 'موعد الحضور', timeText: '05:00'),
                CustomTripCardTimeInfo(text: 'الإنتظار', timeText: '01:00'),
                CustomTripCardTimeInfo(
                  text: 'موعد الإنطلاق',
                  timeText: '06:00',
                ),
              ],
            ),

           const Divider(height: 38, color: Colors.grey, thickness: 1),
          const  Text("27,000 ريال يمني"),
          const  SizedBox(height: 18),
            DefaultButton(
              press: () {
                GoRouter.of(context).push(AppRouter.kChoosePassengersView);
              },
              text: 'احجز الان',
            ),
          ],
        ),
      ),
    );
  }
}
