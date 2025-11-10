import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class Checkboxmethod extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final double size;
  final Color activeColor;
  final Color inactiveColor;
  final Color checkColor;
  final Color borderColor;
  final String text;
  const Checkboxmethod({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 20,
    this.activeColor = Colors.red,
    this.inactiveColor = Colors.white,
    this.checkColor = Colors.white,
    this.borderColor = Colors.grey,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          borderRadius: BorderRadius.circular(size),
          onTap: onChanged == null ? null : () => onChanged!(!value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: value ? activeColor : inactiveColor,
              shape: BoxShape.circle,
              border: Border.all(
                color: value ? activeColor : borderColor,
                width: 1.6,
              ),
            ),
            child: Center(
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 160),
                opacity: value ? 1 : 0,
                child: Icon(Icons.check, size: size * 0.6, color: checkColor),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: Styles.textStyle14.copyWith(fontSize: 12), // حجم مناسب
        ),
      ],
    );
  }
}
