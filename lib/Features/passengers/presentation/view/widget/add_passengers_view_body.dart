import 'package:asfarnna/Features/passengers/presentation/view/widget/custom_text_field_add_passengers.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:asfarnna/core/widget/default_button.dart';
import 'package:awesome_icons/awesome_icons.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AddPassengersViewBody extends StatelessWidget {
  final bool returnToBooking;
  const AddPassengersViewBody({super.key, required this.returnToBooking});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: Column(
            children: [
              Text('مسافر جديد', style: Styles.textStyle18),
              Text(
                'ادخل بيانات المسافر جديد',
                style: Styles.textStyle14.copyWith(color: Colors.grey),
              ),
              SizedBox(height: 26),

              CustomAddPassengersTextField(
                hintText: 'الإسم كامل',
                icon: Icons.person,
              ),
              CustomAddPassengersTextField(
                hintText: 'رقم الهاتف',
                icon: Icons.phone,
              ),
              CustomAddPassengersTextField(
                hintText: 'رقم جواز السفر',
                icon: FontAwesomeIcons.idCard,
              ),
              CustomAddPassengersTextField(
                hintText: ' تاريخ الميلاد ',
                icon: Icons.calendar_today,
              ),
              SizedBox(height: 26),
              DefaultButton(
                text: 'إضافة مسافر',
                press: () {
                  if (returnToBooking) {
                    context.pop();
                  } else {
                    context.pop();
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
