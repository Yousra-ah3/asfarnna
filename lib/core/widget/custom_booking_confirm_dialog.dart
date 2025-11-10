
import 'package:flutter/material.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';

class ConfirmBookingDialog extends StatelessWidget {
  final String title;
  final String message;
  final String cancelText;
  final String confirmText;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const ConfirmBookingDialog({
    super.key,
    required this.title,
    required this.message,
    required this.cancelText,
    required this.confirmText,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        width: 260,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(20),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.check_circle_outline,
                // FontAwesomeIcons.checkCircle,
                size: 55,
                color: Colors.white,
              ),
              const SizedBox(height: 28),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Styles.textStyle18.copyWith(color: kWhiteColor),
              ),
              const SizedBox(height: 4),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Styles.textStyle14.copyWith(color: kIconSettingColor),
              ),
              const SizedBox(height: 16),

              // Checkbox + النص
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Checkbox(
                    value: true,
                    onChanged: (_) {},
                    activeColor: kTextFieldIconColor,
                  ),
                  Expanded(
                    child: RichText(
                      text: TextSpan(
                        style: Styles.textStyle12.copyWith(color: Colors.white),
                        children: [
                          const TextSpan(text: ' أوافق على '),
                          TextSpan(
                            text: 'شروط الاستخدام',
                            style: Styles.textStyle12.copyWith(
                              color: Colors.red,
                            ),
                          ),
                          const TextSpan(text: ' و '),
                          TextSpan(
                            text: '\nسياسة الخصوصية',
                            style: Styles.textStyle12.copyWith(
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // الأزرار
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onCancel,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        cancelText,
                        style: Styles.textStyle16.copyWith(color: Colors.red),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onConfirm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        confirmText,
                        style: Styles.textStyle16.copyWith(color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
