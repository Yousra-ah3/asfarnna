import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomHeaderSetting extends StatelessWidget {
  const CustomHeaderSetting({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),

      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: AssetImage(
              'assets/images/user.png',
            ), // صورة المستخدم
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('صفاء بشير', style: Styles.textStyle14),
              SizedBox(height: 5),
              Text(
                '+967 712345678', // رقم الهاتف
                style: Styles.textStyle14,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
