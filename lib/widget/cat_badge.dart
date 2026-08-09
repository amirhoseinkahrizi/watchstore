
import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_svg/svg.dart';

class Cartbadge extends StatelessWidget {
    const Cartbadge({super.key , this.count=0,});
    final count;
  @override
  Widget build(BuildContext context) {
    return Stack(children: [

     SvgPicture.asset(Assets.svg.cart,  colorFilter: ColorFilter.mode(AppColors.btmNavActiveItem, BlendMode.srcIn),),
     Visibility(
      visible: count>0?true:false,
       child: Positioned(
        right: 0,
        top: 5,
         child: Container(
          height: 20,
          width: 20,
          decoration: BoxDecoration(shape: BoxShape.circle,
          color: AppColors.redcolor
          ),
          child:Center(child: Text(count.toString(), style: LightApptextStyle.discounttextstyle,)) ,
         ),
       
       ),
     )

    ],);
  }
}
