import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class SimpleBlackDialog extends StatelessWidget {
  final String title;
  final String message;
  final String cancelText;
  final String confirmText;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;

  const SimpleBlackDialog({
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
    return Center(
      child: Container(
        width: 300,
        decoration: BoxDecoration(
          color: kPrimaryColor,
          borderRadius: BorderRadius.circular(20),
        ),
        padding:const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
           const   SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Styles.textStyle18.copyWith(color: kWhiteColor)
            ),
         const   SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style:  Styles.textStyle14.copyWith(color: kIconSettingColor)
            ),
        const    SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: onCancel,
                    style: ElevatedButton.styleFrom(
                 
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(cancelText, style:  Styles.textStyle16.copyWith(color: Colors.black)),
                  ),
                ),
              const  SizedBox(width: 15),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onConfirm,
                    style: ElevatedButton.styleFrom(
                    
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(confirmText, style: Styles.textStyle16.copyWith(color: Colors.red)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}