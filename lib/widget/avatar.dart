import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';

class Appavatar extends StatelessWidget {
  const Appavatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppDimmense.large*2),
          child: Image.asset(Assets.png.avatar.path),
          
        ),
        AppDimmense.medium.height,

        Text(AppStrings.chooseProfileImage)
      ],
    );
    
  }
}
