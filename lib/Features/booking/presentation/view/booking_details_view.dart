import 'package:asfarnna/Features/booking/presentation/view/widget/booking_details_view_body.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BookingDetailsView extends StatelessWidget {
  const BookingDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: CustomAppBar(text: 'تفاصيل الرحلة' ,  leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon:const Icon(Icons.arrow_back, color: Colors.white),
        ),),
        body:const BookingDetailsViewBody() ,
    );
  }
}
