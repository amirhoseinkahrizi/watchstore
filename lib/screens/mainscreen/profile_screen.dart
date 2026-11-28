import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/widget/custom_appbar.dart';
import 'package:flutter_application_1/widget/surface_container.dart';
import 'package:flutter_svg/svg.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimmense.medium),
          child: Align(
            alignment: AlignmentGeometry.centerRight,
            child: Text(
              AppStrings.profile,
              style: LightApptextStyle.producttitle,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimmense.large,
            vertical: AppDimmense.medium,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppDimmense.large.height,
              Align(
                alignment: AlignmentGeometry.center,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(600),
                  child: Image.asset(Assets.png.avatar.path),
                ),
              ),
              AppDimmense.medium.height,
              Align(
                alignment: AlignmentGeometry.center,
                child: Text(AppStrings.userProfile),
              ),
              Text(
                AppStrings.activeAddress,
                style: LightApptextStyle.producttitle,
              ),
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.keyboard_arrow_left_rounded),
                  ),
                  Expanded(
                    child: Text(
                      AppStrings.lurem,
                      style: LightApptextStyle.producttitle,
                      softWrap: true,
                      textDirection: TextDirection.rtl,
                      maxLines: 2,
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Divider(thickness: 0.4),
              ),
              ProfileItems(
                content: "6219861070625925",
                svgpath: Assets.svg.postalCode,
              ),
              ProfileItems(
                content: "09031011925",
                svgpath: Assets.svg.postalCode,
              ),
              ProfileItems(
                content: "امیرحسین کهریزی",
                svgpath: Assets.svg.postalCode,
              ),

              Surfacecontainer(
                child: Text(
                  "قوانین و مقرارت",
                  style: LightApptextStyle.producttitle.copyWith(fontSize: 18),
                  textAlign: TextAlign.right,
                ),
              ),
              Surfacecontainer(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ProfileProductProssess(
                      svgpath: Assets.svg.delivered,
                      statusprosses: AppStrings.delivered,
                    ),
                    ProfileProductProssess(
                      svgpath: Assets.svg.cancelled,
                      statusprosses: AppStrings.cancelled,
                    ),
                    ProfileProductProssess(
                      svgpath: Assets.svg.inProccess,
                      statusprosses: AppStrings.inProccess,
                    ),
                  ],
                ),
              ),
              Center(child: Image.asset(Assets.png.group259.path)),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileProductProssess extends StatelessWidget {
  const ProfileProductProssess({
    super.key,
    required this.svgpath,
    required this.statusprosses,
  });
  final String svgpath;
  final String statusprosses;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: AppDimmense.medium,

        children: [
          SvgPicture.asset(svgpath),
          Text(statusprosses, style: LightApptextStyle.titletextstyle),
        ],
      ),
    );
  }
}

class ProfileItems extends StatelessWidget {
  const ProfileItems({super.key, required this.content, required this.svgpath});
  final String svgpath;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppDimmense.medium),
      child: Row(
        spacing: 8,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(content, style: LightApptextStyle.titletextstyle),
          SvgPicture.asset(
            svgpath,
            colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
            height: 25,
          ),
        ],
      ),
    );
  }
}
