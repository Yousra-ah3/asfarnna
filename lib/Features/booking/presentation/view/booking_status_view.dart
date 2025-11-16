import 'package:asfarnna/Features/booking/presentation/view/widget/booking_status_view_body.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';

class BookingStatusView extends StatelessWidget {
  const BookingStatusView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(text: 'الحجوزات'),
      
      backgroundColor:kBackgroundColor,
      body: BookingStatusViewBody(),
    );
  }
}
