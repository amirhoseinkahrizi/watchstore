import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/routes/screen_names.dart';
import 'package:flutter_application_1/widget/app_text_field.dart';
import 'package:flutter_application_1/widget/main_button.dal.dart';

class SendOtpScreen extends StatelessWidget {
  const SendOtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController sendotpcodeController = TextEditingController();
    return Scaffold(
      body: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(Assets.png.mainLogo.path),
            AppDimmense.medium.height,
            Apptextfield(
              label: AppStrings.enterYourNumber,
              controller: sendotpcodeController,
              hint: AppStrings.hintPhoneNumber,
              textInputType: TextInputType.number,
            ),
            AppDimmense.large.height,
            Mainbutton(
              onPressed: () { Navigator.pushNamed(context, ScreenNames.getOtpScreen , arguments: sendotpcodeController.text);
                
              },
              text: AppStrings.next,
            ),
          ],
        ),
      ),
    );
  }
}
