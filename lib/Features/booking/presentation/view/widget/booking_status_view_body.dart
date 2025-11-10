import 'package:asfarnna/Features/booking/presentation/view/widget/booking_statue_footer_info.dart';
import 'package:asfarnna/Features/booking/presentation/view/widget/booking_statue_router_info.dart';
import 'package:asfarnna/Features/booking/presentation/view/widget/booking_statue_time_info.dart';
import 'package:asfarnna/Features/booking/presentation/view/widget/custom_button_booking_statue.dart';
import 'package:asfarnna/core/widget/custom_detailes_card.dart';
import 'package:awesome_icons/awesome_icons.dart';
import 'package:flutter/material.dart';

class BookingStatusViewBody extends StatelessWidget {
  const BookingStatusViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomButtonBookingStatus(text: 'تم الحجز', onPressed: () {}),
                CustomButtonBookingStatus(text: 'مستمر', onPressed: () {}),
                CustomButtonBookingStatus(
                  text: 'الغاء الحجز',
                  onPressed: () {},
                ),
              ],
            ),

            CustomDetailesCard(
              margin: const EdgeInsets.only(bottom: 14, top: 14),
              padding: const EdgeInsets.only(
                top: 14,
                bottom: 14,
                left: 18,
                right: 20,
              ),
              child: Column(
                children: [
                  BookingStatueRouterInfo(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      BookingStatueTimeInfo(text: 'موعد الحضور', time: '05:00'),
                      BookingStatueTimeInfo(text: 'الإنتظار', time: '01:00'),
                      BookingStatueTimeInfo(
                        text: 'موعد الإنطلاق',
                        time: '06:00',
                      ),
                    ],
                  ),
                  Divider(height: 38, color: Colors.grey, thickness: 1),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      BookingStatueFooterInfo(
                        icon: Icons.person,
                        text: 'شخص واحد',
                      ),
                      BookingStatueFooterInfo(
                        icon: Icons.calendar_today,
                        text: '17 أكتوبر',
                      ),
                      BookingStatueFooterInfo(
                        icon: FontAwesomeIcons.moneyBillAlt,
                        text: '27000 ريال يمني',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
