import 'package:flutter/material.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';

class Surfacecontainer extends StatelessWidget {
  const Surfacecontainer({super.key, required this.child});
  final child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(
        AppDimmense.medium,
        AppDimmense.medium,
        AppDimmense.medium,
        0,
      ),
      padding: EdgeInsets.all(AppDimmense.medium),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimmense.medium),
        color: AppColors.surfaceColor,
      ),
      child: child,
    );
  }
}
