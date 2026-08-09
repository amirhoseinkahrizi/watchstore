import 'package:flutter/material.dart';
import 'package:flutter_application_1/resurs/colors.dart';

 abstract class LightApptextStyle {
   LightApptextStyle._();
  static final TextStyle titletextstyle = TextStyle(
    fontFamily: 'dana',
    fontSize: 14,
    color: AppColors.title,
    fontWeight: FontWeight.w500,
  );

    static final TextStyle seletedtabs = TextStyle(
    fontFamily: 'dana',
    fontSize: 14,
    color: Colors.black,
    fontWeight: FontWeight.w500,
  );

     static final TextStyle unseletedtabs = TextStyle(
    fontFamily: 'dana',
    fontSize: 14,
    color: AppColors.title.withAlpha(125),
    fontWeight: FontWeight.w500,
  );
  static final TextStyle producttitle=TextStyle(
    fontFamily: 'dana',
    fontSize: 18,
    fontWeight: FontWeight.w400,
    color: AppColors.title
  );
    static final TextStyle hinttextstyle = TextStyle(
    fontFamily: 'dana',
    fontSize: 14,
    color: AppColors.hint,
    fontWeight: FontWeight.w300,
  );
 static final TextStyle primarycolortextstyle = TextStyle(
    fontFamily: 'dana',
    fontSize: 14,
    color: AppColors.primaryColor,
    fontWeight: FontWeight.w400,
  );

   static final TextStyle avatartextstyle = TextStyle(
    fontFamily: 'dana',
    fontSize: 13,
    color: AppColors.title,
    fontWeight: FontWeight.w300,
  );
     static final TextStyle btmnavinactiveitem = TextStyle(
    fontFamily: 'dana',
    fontSize: 12,
    color: AppColors.btmNavInActiveItem,
    fontWeight: FontWeight.w500,
  );
     static final TextStyle btmnavactiveitem = TextStyle(
    fontFamily: 'dana',
    fontSize: 12,
    color: AppColors.btmNavActiveItem,
    fontWeight: FontWeight.w500,
  );
  static final TextStyle discounttextstyle=TextStyle(
    fontFamily: 'dana',
    fontWeight: FontWeight.normal,
    color: Colors.white,
    fontSize: 14
  );
  static final TextStyle taglist=TextStyle(
     fontFamily: 'dana',
    fontWeight: FontWeight.normal,
    color: Colors.white,
    fontSize: 14

  );
  static final TextStyle oldprice=TextStyle(
    fontFamily: 'dana',
    fontWeight: FontWeight.normal,
    color: AppColors.oldPrice,
    fontSize: 14,
    decoration: TextDecoration.lineThrough  );

   static final TextStyle amazing =TextStyle(
    fontFamily: 'dana'
    ,fontWeight: FontWeight.bold,
    fontSize: 24,
    color: AppColors.amazingColor
   );

   static final TextStyle timer =TextStyle(
    fontFamily: 'dana',
    fontWeight: FontWeight.w400,
     color: Colors.blue
   );

}
