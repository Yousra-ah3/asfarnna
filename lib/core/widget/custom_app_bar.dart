import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/style.dart';
import 'package:flutter/material.dart';


class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key, required this.text, this.leading});
  final String text;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 4,
      shadowColor: Colors.grey,

      centerTitle: true,
      title: Text(
        text,
        style: Styles.textStyle16.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.normal,
        ),
      ),
      backgroundColor: kPrimaryColor,
      leading: leading,
      automaticallyImplyLeading: leading == null ? false : true,

      //Icon(Icons.arrow_back, color: Colors.white),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
