import 'package:asfarnna/Features/home/presentation/view/widget/result_search_trip.dart';
import 'package:asfarnna/Features/home/presentation/view/widget/custom_text_field_search_date.dart';
import 'package:flutter/material.dart';

class ResultSearchViewBody extends StatelessWidget {
  const ResultSearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final DateTime selectedDate = DateTime.now();

    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 16, left: 16, top: 18),
            child: CustomTextFieldSearchDate(
              onTap: () {},
              selectedDate: selectedDate,
            ),
          ),
          const SizedBox(height: 10),
          ListView.builder(
            itemCount: 6,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              return const ResultSearchTrip();
            },
          ),
        ],
      ),
    );
  }
}
