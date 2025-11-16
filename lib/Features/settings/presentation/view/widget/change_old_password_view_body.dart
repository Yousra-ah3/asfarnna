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
             const Text('تغيير كلمة السر ', style: Styles.textStyle18),
             const   SizedBox(height: 4),
              Text(
                'قم بتغيير كلمة السر',
                style: Styles.textStyle14.copyWith(color: Colors.grey),
              ),
             const SizedBox(height: 26),
           const   CustomTextFieldWidget(
                hintText: 'ادخل كلمة السر القديمة',
                icon: Icons.remove_red_eye,
              ),
             const CustomTextFieldWidget(
                hintText: 'ادخل كلمة السر الجديدة',
                icon: Icons.remove_red_eye,
              ),
          const    CustomTextFieldWidget(
                hintText: 'قم بإعادة كلمة السر الجديدة',
                icon: Icons.remove_red_eye,
              ),
            const    SizedBox(height: 26),
              DefaultButton(text: 'تغيير كلمة السر', press: () {}),
            ],
          ),
        ),
      ),
    );
  }
}
