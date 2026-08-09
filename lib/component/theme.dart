import 'package:flutter/material.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';

ThemeData lightthemedata() {
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,
    primaryColor: AppColors.primaryColor,
    iconTheme: IconThemeData(color: AppColors.btmNavActiveItem),
     inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return AppColors.focusedTextField;
        } else {
          return AppColors.unFocusedTextField;
        }
      }),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.borderColor),
        borderRadius: BorderRadius.all(Radius.circular(AppDimmense.medium)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(AppDimmense.medium)),
        borderSide: BorderSide(color: AppColors.focusedBorderColor, width: 2.5),

      ),
      
    ),

   );
}
