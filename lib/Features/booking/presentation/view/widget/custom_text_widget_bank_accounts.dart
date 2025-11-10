import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomTextWidgetBankAccount extends StatelessWidget {
  const CustomTextWidgetBankAccount({
    super.key,
    required this.accountName,
    required this.accountNumber,
  });
  final String accountName;
  final String accountNumber;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8.0, bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(accountName, style: Styles.textStyle12),
          Text(accountNumber, style: Styles.textStyle12),
        ],
      ),
    );
  }
}
