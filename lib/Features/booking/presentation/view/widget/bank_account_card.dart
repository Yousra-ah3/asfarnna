import 'package:asfarnna/Features/booking/presentation/view/widget/custom_text_widget_bank_accounts.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:asfarnna/core/widget/custom_attach_transfer_dialog.dart';
import 'package:asfarnna/core/widget/custom_detailes_card.dart';
import 'package:flutter/material.dart';

class BankAccountCard extends StatelessWidget {
  const BankAccountCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomDetailesCard(
      child: Column(
        children: [
          Text(
            'الحسابات البنكية',

            style: Styles.textStyle14.copyWith(fontWeight: FontWeight.bold),
          ),
       const   SizedBox(height: 12),
       const   CustomTextWidgetBankAccount(
            accountName:
                ' بنك الكريمي '
                ' (يمني)',
            accountNumber: '2888654378007',
          ),
        const  CustomTextWidgetBankAccount(
            accountName:
                ' بنك الكريمي '
                ' (سعودي)',
            accountNumber: '8765876543987',
          ),

       const   CustomTextWidgetBankAccount(
            accountName:
                'ون كاش'
                ' (يمني)',
            accountNumber: '2888654378007',
          ),
        const   SizedBox(height: 12),
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => const AttachTransferDialog(),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
             const   Icon(Icons.download_outlined , size: 18 , color: kIconSettingColor,),
             const   SizedBox(width: 4,),
                Text(
                  'أرفق سند الحوالة ',
                  style: Styles.textStyle14.copyWith(color: kIconSettingColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
