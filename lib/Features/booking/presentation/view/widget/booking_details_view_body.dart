import 'package:asfarnna/Features/booking/presentation/view/widget/bank_account_card.dart';
import 'package:asfarnna/Features/booking/presentation/view/widget/trip_booking_detailes.dart';
import 'package:asfarnna/core/widget/custom_booking_confirm_dialog.dart';

import 'package:asfarnna/core/widget/custom_check_box.dart';
import 'package:asfarnna/core/widget/custom_detailes_card.dart';
import 'package:asfarnna/core/widget/custom_title.dart';
import 'package:flutter/material.dart';
import 'package:asfarnna/Features/booking/presentation/view/widget/passenger_info_card.dart';
import 'package:asfarnna/constant.dart';

import 'package:asfarnna/core/widget/default_button.dart';

class BookingDetailsViewBody extends StatefulWidget {
  const BookingDetailsViewBody({super.key});

  @override
  State<BookingDetailsViewBody> createState() => _BookingDetailsViewBodyState();
}

class _BookingDetailsViewBodyState extends State<BookingDetailsViewBody> {
  bool isCash = true;
  bool isTransfer = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
         const     CustomTitle(text: 'بيانات المسافر'),
              const SizedBox(height: 14),
              const PassengerInfoCard(text: 'الإسم', iconData: Icons.person),
              const PassengerInfoCard(
                text: 'رقم الجواز',
                iconData: Icons.badge,
              ),
          const    CustomTitle(text: 'تفاصيل الرحلة'),
          const    CustomDetailesCard(
                margin:  EdgeInsets.only(bottom: 14, top: 14),
                padding:  EdgeInsets.only(
                  top: 14,
                  bottom: 14,
                  left: 18,
                  right: 20,
                ),
                child: Column(
                  children:  [
                    TripBookingDetailes(
                      title: 'اسم الشركة',
                      subTitle: 'باصات المتصدر للنقل',
                    ),
                    TripBookingDetailes(
                      title: 'تاريخ الرحلة',
                      subTitle: '17-10-2025',
                    ),
                    TripBookingDetailes(title: 'من مدينة', subTitle: 'إب'),
                    TripBookingDetailes(title: 'إلى مدينة', subTitle: 'جدة'),
                    TripBookingDetailes(
                      title: 'موعد الحضور',
                      subTitle: '5:00 م',
                    ),
                    TripBookingDetailes(
                      title: 'مدة الإنتظار',
                      subTitle: 'ساعة',
                    ),
                    TripBookingDetailes(
                      title: 'موعد الإقلاع',
                      subTitle: '6:00 م',
                    ),
                  ],
                ),
              ),
            const  CustomTitle(text: 'تفاصيل الدفع'),

          const    CustomDetailesCard(
                margin:  EdgeInsets.only(bottom: 14, top: 14),
                padding:  EdgeInsets.only(
                  top: 14,
                  bottom: 14,
                  left: 18,
                  right: 20,
                ),
                child: Column(
                  children:  [
                    TripBookingDetailes(title: 'عدد المقاعد', subTitle: '1'),
                    TripBookingDetailes(
                      title: 'سعر التذكرة',
                      subTitle: '30,000 ريال يمني',
                    ),
                    TripBookingDetailes(
                      title: 'إجمالي سعر التذكرة',
                      subTitle: '30,000 ريال يمني',
                      subTitleColor: Colors.green,
                    ),
                  ],
                ),
              ),
            const  CustomTitle(text: 'طريقة الدفع'),

              CustomDetailesCard(
                margin: const EdgeInsets.only(bottom: 14, top: 14),
                padding: const EdgeInsets.only(
                  top: 14,
                  bottom: 14,
                  left: 18,
                  right: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Checkboxmethod(
                      text: 'نقداً',
                      value: isCash,
                      inactiveColor: kWhiteColor,
                      borderColor: kTextFieldIconColor,
                      onChanged: (v) {
                        setState(() {
                          isCash = true;
                          isTransfer = false;
                        });
                      },
                      activeColor: kPrimaryColor,
                      checkColor: Colors.white,
                    ),
                    Checkboxmethod(
                      text: 'حوالة مالية',
                      value: isTransfer,
                      inactiveColor: kWhiteColor,
                      borderColor: kTextFieldIconColor,
                      onChanged: (v) {
                        setState(() {
                          isTransfer = true;
                          isCash = false;
                        });
                      },
                      activeColor: kPrimaryColor,
                      checkColor: Colors.white,
                    ),
                  ],
                ),
              ),

              //  هنا تظهر بطاقة الحساب البنكي فقط عند اختيار "حوالة مالية"
              if (isTransfer) const BankAccountCard(),

              const SizedBox(height: 8),
              DefaultButton(
                text: 'احجز الآن',
                press: () {
                  showDialog(
                    context: context,
                    barrierDismissible: true,
                    builder: (context) => ConfirmBookingDialog(
                      title: 'تأكيد الحجز',
                      message: 'هل ترغب بتأكيد الحجز ؟',
                      cancelText: 'إلغاء',
                      confirmText: 'تأكيد',
                      onCancel: () => Navigator.pop(context),
                      onConfirm: () {
                        // كود التأكيد
                        Navigator.pop(context);
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
