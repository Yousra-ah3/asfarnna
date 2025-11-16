import 'package:asfarnna/Features/passengers/presentation/view/widget/edit_passengers_view_body.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/widget/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class EditPassengersView extends StatelessWidget {
  const EditPassengersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: CustomAppBar(
        text: 'تعديل بيانات المسافر',
        leading: IconButton(
          onPressed: () {
            GoRouter.of(context).pop();
          },
          icon:const  Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body:const EditPassengersViewBody(),
    );
  }
}
