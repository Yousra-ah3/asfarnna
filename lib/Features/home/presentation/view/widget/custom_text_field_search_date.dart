import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomTextFieldSearchDate extends StatelessWidget {
  const CustomTextFieldSearchDate({
    super.key,
    required this.onTap,
    required this.selectedDate,
  });
  final void Function() onTap;
  final DateTime selectedDate;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(DateFormat('yyyy-MM-dd').format(selectedDate)),
            const Icon(Icons.calendar_today_outlined),
          ],
        ),
      ),
    );
  }
}
