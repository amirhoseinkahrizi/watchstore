import 'package:flutter/material.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';

ThemeData lightthemedata() {
  return ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Appolors.scaffoldBackgroundColor,
    primaryColor: Appolors.primaryColor,
    iconTheme: IconThemeData(color: Appolors.btmNavActiveItem),
     inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: WidgetStateColor.resolveWith((states) {
        if (states.contains(WidgetState.focused)) {
          return Appolors.focusedTextField;
        } else {
          return Appolors.unFocusedTextField;
        }
      }),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Appolors.borderColor),
        borderRadius: BorderRadius.all(Radius.circular(AppDimmense.medium)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(AppDimmense.medium)),
        borderSide: BorderSide(color: Appolors.focusedBorderColor, width: 2.5),

      ),
      
    ),

   );
}
