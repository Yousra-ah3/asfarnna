import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomCheckboxBusType extends StatelessWidget {
  const CustomCheckboxBusType({super.key, required this.text, required this.onChanged, required this.value});
  final String text;
  final void Function(bool?) onChanged;
  final bool value;
  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Row(
        children: [
          Checkbox(value: false, onChanged: (_) {}),

           Text(
         text ,
            style: Styles.textStyle14.copyWith(fontSize: 12), // حجم مناسب
          ),
        ],
      ),
    );
  }
}
