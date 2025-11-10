import 'package:asfarnna/core/utils/style.dart';
import 'package:asfarnna/core/widget/custom_text_field_widget.dart';
import 'package:asfarnna/core/widget/default_button.dart';
import 'package:flutter/material.dart';

class ChangeOldPasswordViewBody extends StatelessWidget {
  const ChangeOldPasswordViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
          child: Column(
            children: [
              Text('تغيير كلمة السر ', style: Styles.textStyle18),
                SizedBox(height: 4),
              Text(
                'قم بتغيير كلمة السر',
                style: Styles.textStyle14.copyWith(color: Colors.grey),
              ),
              SizedBox(height: 26),
              CustomTextFieldWidget(
                hintText: 'ادخل كلمة السر القديمة',
                icon: Icons.remove_red_eye,
              ),
              CustomTextFieldWidget(
                hintText: 'ادخل كلمة السر الجديدة',
                icon: Icons.remove_red_eye,
              ),
              CustomTextFieldWidget(
                hintText: 'قم بإعادة كلمة السر الجديدة',
                icon: Icons.remove_red_eye,
              ),
                SizedBox(height: 26),
              DefaultButton(text: 'تغيير كلمة السر', press: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
