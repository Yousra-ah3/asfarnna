import 'package:asfarnna/core/utils/assests.dart';
import 'package:flutter/material.dart';

class CustomTripCardHeader extends StatelessWidget {
  const CustomTripCardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.asset(AssestsData.logoCompany, width: 45),
      title: const Text("باصات المتصدر"),
      subtitle: const Text("17-10-2025"),
    );
  }
}
