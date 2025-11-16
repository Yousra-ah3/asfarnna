import 'package:asfarnna/Features/passengers/presentation/view/widget/custom_button_text_add_new_passengers.dart';
import 'package:asfarnna/core/utils/app_route.dart';
import 'package:asfarnna/core/utils/style.dart';

import 'package:asfarnna/core/widget/custom_small_card.dart';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PassengersViewBody extends StatelessWidget {
  const PassengersViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Column(
          children: [
         const   SizedBox(height: 8),
            CustomSmallCard(
              child: Padding(
                padding: const EdgeInsets.only(right: 24),
                child: ListTile(
                  title: const Text('صفاء بشير عزيز', style: Styles.textStyle14),

                  trailing: IconButton(
                    onPressed: () {
                      GoRouter.of(context).push(AppRouter.kEditPassengersView);
                    },
                    icon:const  Icon(Icons.edit),
                  ),
                  subtitle: const Text('739367120', style: Styles.textStyle14),
                ),
              ),
            ),
          const  SizedBox(height: 12),
         const   CustomButtonTextAddNewPassengers(),
          ],
        ),
      ),
    );
  }
}
