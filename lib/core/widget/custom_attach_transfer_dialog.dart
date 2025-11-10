import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AttachTransferDialog extends StatelessWidget {
  const AttachTransferDialog({super.key});

  final String whatsappNumber = "+967 739367120"; // بدلي الرقم

  void openWhatsApp() async {
    final url = "https://wa.me/$whatsappNumber?text=مرحباً، إليك سند الحوالة.";
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: const EdgeInsets.all(20),
        height: 230,
        child: Column(
          children: [
            Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "إرسال سند الحوالة",
              style:Styles.textStyle16
            ),
            const SizedBox(height: 10),
             Text(
              "يجب إرسال صورة سند الحوالة عبر الواتساب لتأكيد عملية الدفع",
              textAlign: TextAlign.center,
              style:  Styles.textStyle14.copyWith(color: Colors.black54)
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: openWhatsApp,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      shape: RoundedRectangleBorder(
                        
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:  Text("إرسال عبر واتساب" , style: Styles.textStyle12.copyWith(color: kWhiteColor),),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.grey.shade300,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:  Text(
                      "إلغاء",
                     style: Styles.textStyle12.copyWith(color: Colors.black)
                    ),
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
