
import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_svg/svg.dart';

class BtmNavItem extends StatelessWidget {
  String iconpath;
  String texticon;
  bool isactive;
  void Function() ontab;

  BtmNavItem({
    super.key,
    required this.iconpath,
    required this.texticon,
    required this.isactive,
    required this.ontab
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
       onTap: ontab,
      
      child: Container(
        color: AppColors.btmNavColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              iconpath,
              colorFilter: ColorFilter.mode(
                isactive
                    ? AppColors.btmNavActiveItem
                    : AppColors.btmNavInActiveItem,
                BlendMode.srcATop,
              ),
            ),
            AppDimmense.small.height,
            Text(
              texticon,
              style: isactive
                  ? LightApptextStyle.btmnavactiveitem
                  : LightApptextStyle.btmnavinactiveitem,
            ),
          ],
        ),
      ),
    );
  }
}