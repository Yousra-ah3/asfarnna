import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomModalDialog extends StatelessWidget {
  final IconData icon;

  final String message;
  final String cancelText;
  final String confirmText;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const CustomModalDialog({
    super.key,
    required this.icon,

    required this.message,
    required this.cancelText,
    required this.confirmText,
    required this.onCancel,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Material(
        color: Colors.black.withAlpha(40), // خلفية مظللة
        child: Center(
          child: GestureDetector(
            onTap: () {},
            child: Container(
              width: 285,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // الجزء الوردي مع الأيقونة
                  Container(
                    width: double.infinity,
                    padding:const EdgeInsets.symmetric(vertical: 30),
                    decoration: const BoxDecoration(
                      color:  Color(0xffefbdc2),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Icon(icon, size: 60, color: const Color(0xffe41e39)),
                  ),
                  // الجزء الأبيض مع النص والأزرار
                  Container(
                    padding:const EdgeInsets.all(22),
                    decoration:const BoxDecoration(
                      color: Color(0xfff1efef),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          message,
                          textAlign: TextAlign.center,
                          style: Styles.textStyle14,
                        ),
                    const    SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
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
                                  style: Styles.textStyle14.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: kGoogleColor,
                                  ),
                                ),
                              ),
                            ),
                       const     SizedBox(width: 16),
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
                                  style: Styles.textStyle14.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
