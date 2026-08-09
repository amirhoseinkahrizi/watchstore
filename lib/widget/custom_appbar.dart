import 'package:flutter/material.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';

class CustomAppBar extends StatelessWidget implements PreferredSize {
  const CustomAppBar({super.key, required this.child});
  @override
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Container(
        height: preferredSize.height,
        margin: EdgeInsets.symmetric(horizontal: AppDimmense.small),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.shadow,
              offset: Offset(1, 2),
              blurRadius: 5,
            ),
          ],
          color: AppColors.appbar,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(AppDimmense.medium),
            bottomRight: Radius.circular(AppDimmense.medium),
          ),
        ),
        child: child,
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => Size.fromHeight(60);
}