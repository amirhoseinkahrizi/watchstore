import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/colors.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/widget/app_carouselslider.dart';
import 'package:flutter_application_1/widget/btn_app_bar.dart';
import 'package:flutter_application_1/widget/cat_icons.dart';
import 'package:flutter_application_1/widget/product_items.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              BtnAppBar(ontab: () {}),
              AppCarouselSlider(),
              Row(
                children: [
                  CatIcons(
                    title: AppStrings.desktop,
                    svgPath: Assets.svg.desktop,
                    ontab: () {},
                    gradientcolor: AppColors.catDesktopColors,
                  ),
                  CatIcons(
                    title: AppStrings.digital,
                    svgPath: Assets.svg.digital,
                    ontab: () {},
                    gradientcolor: AppColors.catDigitalColors,
                  ),
                  CatIcons(
                    title: AppStrings.smart,
                    svgPath: Assets.svg.smart,
                    ontab: () {},
                    gradientcolor: AppColors.catSmartColors,
                  ),
                  CatIcons(
                    title: AppStrings.classic,
                    svgPath: Assets.svg.clasic,
                    ontab: () {},
                    gradientcolor: AppColors.catClasicColors,
                  ),
                ],
              ),

              SingleChildScrollView(
                reverse: true,
                scrollDirection: Axis.horizontal,
                physics: ClampingScrollPhysics(),
                child: Row(
                  children: [
                    SizedBox(
                      height: 350,
                      child: ListView.builder(
                        padding: EdgeInsets.all(AppDimmense.large),
                        itemCount: 8,
                        scrollDirection: Axis.horizontal,
                        physics: ClampingScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return ProductItems(productname: "کسشعر", price: 12560000);
                        },
                      ),
                    ),
                    VerticalText(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



class VerticalText extends StatelessWidget {
  const VerticalText({super.key});

  @override
  Widget build(BuildContext context) {
    return RotatedBox(
      quarterTurns: -1,

      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.arrow_upward_outlined, size: AppDimmense.large * 1.25),

              Text(" مشاهده همه", style: LightApptextStyle.producttitle),
            ],
          ),
          Text(" شگفت انگیز", style: LightApptextStyle.amazing),
        ],
      ),
    );
  }
}
