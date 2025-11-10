import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:asfarnna/Features/navigation/presentation/manager/cubit/nav_cubit.dart';

class NavigationBarItem extends StatelessWidget {
  const NavigationBarItem({super.key, required this.currentIndex});
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<NavCubit>();

    final icons = [
      Icons.home,
      Icons.group,
      Icons.receipt_long,
      Icons.settings,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF0B2849),
        borderRadius: BorderRadius.circular(50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(icons.length, (index) {
          final isSelected = index == currentIndex;
          return GestureDetector(
            onTap: () {
              cubit.changePage(index); // ✅ يبدل الصفحة بدون GoRouter
            },
            child: Container(
              decoration: BoxDecoration(
                color: isSelected ? Colors.white : Colors.transparent,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(10),
              child: Icon(
                icons[index],
                color: isSelected ? const Color(0xFF0B2849) : Colors.white,
                size: 26,
              ),
            ),
          );
        }),
      ),
    );
  }
}