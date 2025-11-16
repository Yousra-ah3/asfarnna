import 'package:asfarnna/Features/passengers/presentation/view/widget/add_passengers_view_body.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddPassengersView extends StatelessWidget {
  final bool returnToBooking;
  const AddPassengersView({super.key, this.returnToBooking= false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: CustomAppBar(
        text: 'إضافة مسافر',
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: AddPassengersViewBody(
        returnToBooking :returnToBooking,
      ),
    );
  }
}
