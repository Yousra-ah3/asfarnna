import 'package:asfarnna/Features/booking/presentation/view/widget/chosse_passengers_for_booking_view_body.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChossePassengersForBookingView extends StatelessWidget {
  const ChossePassengersForBookingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
  
       appBar: CustomAppBar(text: 'اختار مسافر' ,  leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon:const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body:const ChossePassengersForBookingViewBody(),
    );
  }
}
