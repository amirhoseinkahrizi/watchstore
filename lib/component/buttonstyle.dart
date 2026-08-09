import 'package:flutter/material.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';

class Appbuttonstyle {
  Appbuttonstyle._();
static  ButtonStyle appbuttonStyle = ButtonStyle(
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(AppDimmense.medium)
      ),
      
    ),
    backgroundColor: WidgetStatePropertyAll(AppColors.primaryColor),
    foregroundColor: WidgetStatePropertyAll(AppColors.mainButtonText)
   );
}
