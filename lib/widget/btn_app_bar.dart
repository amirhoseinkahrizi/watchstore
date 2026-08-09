
import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_svg/svg.dart';

class BtnAppBar extends StatelessWidget {
    const BtnAppBar({
    super.key,required this.ontab
  });
final VoidCallback ontab;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontab,
      child: Container(
        margin: EdgeInsets.all(AppDimmense.medium),
        padding: EdgeInsets.all(AppDimmense.medium),
        height: 70,
        width: double.infinity,
       
        decoration: BoxDecoration(
           color: AppColors.searchBar,
           boxShadow: [
            BoxShadow(color: AppColors.shadow,
            offset: Offset(1,3),
            blurRadius:2,
      
            ),
          
           ],
          borderRadius: BorderRadius.all(
            Radius.circular(AppDimmense.large),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(Assets.svg.search),
            Text(AppStrings.searchProduct, style: LightApptextStyle.hinttextstyle,),
            Image.asset(Assets.png.mainLogo.path)
          ],
        ),
      ),
    );
  }
}
