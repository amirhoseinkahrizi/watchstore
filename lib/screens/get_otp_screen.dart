import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/routes/screen_names.dart';
import 'package:flutter_application_1/widget/app_text_field.dart';
import 'package:flutter_application_1/widget/main_button.dal.dart';

class GetOtpScreen extends StatelessWidget {
  const GetOtpScreen({super.key});
  @override
  Widget build(BuildContext context) {
    TextEditingController sendotpcodecontoroller = TextEditingController();
    String phonenumber = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(Assets.png.mainLogo.path),
              AppDimmense.large.height,

              Text(
                style: LightApptextStyle.titletextstyle,
                AppStrings.otpCodeSendFor.replaceAll(
                  AppStrings.replace,
                  phonenumber,
                ),
              ),
              AppDimmense.small.height,
              Text(
                AppStrings.wrongNumberEditNumber,
                style: LightApptextStyle.primarycolortextstyle,
              ),
              AppDimmense.large.height,

              Apptextfield(
                label: AppStrings.enterVerificationCode,
                controller: sendotpcodecontoroller,
                prefixtext: "02:59",
                hint: AppStrings.hintVerificationCode,
              ),
              AppDimmense.large.height,

              Mainbutton(
                onPressed: () {
                 Navigator.pushNamed(context,  ScreenNames.registerSreen);
                },
                text: AppStrings.enterVerificationCode,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
