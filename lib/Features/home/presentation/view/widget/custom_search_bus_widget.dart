import 'package:asfarnna/Features/home/presentation/view/widget/custom_checkbox_bus_type.dart';
import 'package:asfarnna/Features/home/presentation/view/widget/custom_text_field_search.dart';
import 'package:asfarnna/Features/home/presentation/view/widget/custom_text_field_search_date.dart';
import 'package:asfarnna/core/utils/app_route.dart';

import 'package:asfarnna/core/widget/default_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomSearchBusWidget extends StatefulWidget {
  const CustomSearchBusWidget({super.key});

  @override
  State<CustomSearchBusWidget> createState() => _CustomSearchBusWidgetState();
}

class _CustomSearchBusWidgetState extends State<CustomSearchBusWidget> {
  String fromCity = "من";
  String toCity = "إلى";
  DateTime selectedDate = DateTime.now();

  List<String> cities = [
    "صنعاء",
    "عدن",
    "تعز",
    "الحديدة",
    "مأرب",
    "إب",
    "المكلا",
    "جدة",
  ];

  void _selectCity(bool isFrom) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return ListView(
          children: cities.map((city) {
            return ListTile(
              title: Center(child: Text(city)),
              onTap: () {
                setState(() {
                  if (isFrom) {
                    fromCity = city;
                  } else {
                    toCity = city;
                  }
                });
                Navigator.pop(context);
              },
            );
          }).toList(),
        );
      },
    );
  }

  void _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 35 , ),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow:const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset:  Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomTextFieldSearch(onTap: () => _selectCity(true), text: fromCity),
       const   SizedBox(height: 5),
       const   Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Icon(Icons.arrow_upward, size: 18, color: Color(0xff7D7B7B)),
              Icon(Icons.arrow_downward, size: 18, color: Color(0xff7D7B7B)),
            ],
          ),
        const  SizedBox(height: 5),

          CustomTextFieldSearch(onTap: () => _selectCity(true), text: toCity),
          const SizedBox(height: 10),

          Row(
            children: [
              CustomCheckboxBusType(
                text: "باصات VIP",
                onChanged: (_) {},
                value: false,
              ),
              CustomCheckboxBusType(
                text: "باصات اقتصادي",
                onChanged: (_) {},
                value: false,
              ),
            ],
          ),
          CustomTextFieldSearchDate(
            onTap: _selectDate,
            selectedDate: selectedDate,
          ),
          const SizedBox(height: 15),
          DefaultButton(
            text: "البحث",
            press: () {
              GoRouter.of(context).push(AppRouter.kSearchResultView);
               
            },
          ),
        ],
      ),
    );
  }
}
