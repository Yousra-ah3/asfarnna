import 'package:asfarnna/Features/passengers/presentation/view/widget/custom_button_text_add_new_passengers.dart';
import 'package:asfarnna/core/utils/app_route.dart';

import 'package:asfarnna/core/utils/style.dart';

import 'package:asfarnna/core/widget/custom_small_card.dart';
import 'package:asfarnna/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChossePassengersForBookingViewBody extends StatelessWidget {
  const ChossePassengersForBookingViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(top: 8, bottom: 20),
              child: Column(
                children: [
                  CustomSmallCard(
                    child: Padding(
                      padding: EdgeInsets.only(right: 24),
                      child: ListTile(
                        title: Text(
                          'صفاء بشير عزيز',
                          style: Styles.textStyle14,
                        ),
                        subtitle: Text('739367120', style: Styles.textStyle14),
                        trailing: IconButton(
                          onPressed: () {},
                          icon: Icon(Icons.check_box),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                  CustomButtonTextAddNewPassengers(returnToBooking: true),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
            child: DefaultButton(
              text: 'متابعة',
              press: () {
                GoRouter.of(context).push(AppRouter.kBookingDetailsView);
              },
            ),
          ),
        ],
      ),
    );
  }
}
