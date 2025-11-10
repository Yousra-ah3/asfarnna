import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/assests.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';

class CustomContainerLogo extends StatelessWidget {
  const CustomContainerLogo({
    super.key,
    this.icons,
    this.onPressed,
    this.alignment = Alignment.topRight,
  });
  final IconData? icons;
  final AlignmentGeometry alignment;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.35,
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),

        image: const DecorationImage(
          image: AssetImage(AssestsData.logo),
          fit: BoxFit.cover,
        ),
      ),

      child: Stack(
        children: [
          SafeArea(
            child: Align(
              alignment: alignment,
              child: IconButton(
                icon: Icon(icons, color: Colors.white, size: 22),
                onPressed: onPressed,
              ),
            ),
          ),
          Positioned(
            bottom: 55,
            left: 0,
            right: 0,
            child: Text(
              'وجهتك الأفضل لسفر سهل ومريح',
              textAlign: TextAlign.center,
              style: Styles.textStyle14.copyWith(color: kSecondColor),
            ),
          ),
        ],
      ),
    );
  }
}
