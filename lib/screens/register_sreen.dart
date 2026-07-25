import 'package:flutter/material.dart';
 import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/routes/screen_names.dart';
import 'package:flutter_application_1/widget/app_text_field.dart';
import 'package:flutter_application_1/widget/avatar.dart';
import 'package:flutter_application_1/widget/main_button.dal.dart';
import 'package:flutter_application_1/widget/registraionappbar.dart';

class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  TextEditingController nameLastNametexteditingcontoroler =
      TextEditingController();
  TextEditingController homenumbertexteditingcontoroler =
      TextEditingController();
  TextEditingController addresstexteditingcontoroler = TextEditingController();
  TextEditingController postalcodetexteditingcontoroler =
      TextEditingController();
  TextEditingController locationtexteditingcontoroler = TextEditingController();

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        appBar: RegisterAppBar(size: size),
        body: SafeArea(
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Appavatar(),
                  Apptextfield(
                    label: AppStrings.nameLastName,
                    controller: nameLastNametexteditingcontoroler,
                    hint: AppStrings.hintAddress,
                  ),
                  Apptextfield(
                    label: AppStrings.homeNumber,
                    controller: nameLastNametexteditingcontoroler,
                    hint: AppStrings.hintHomeNumber,
                  ),
                  Apptextfield(
                    label: AppStrings.address,
                    controller: addresstexteditingcontoroler,
                    hint: AppStrings.hintAddress,
                  ),
                  Apptextfield(
                    label: AppStrings.postalCode,
                    controller: postalcodetexteditingcontoroler,
                    hint: AppStrings.hintPostalCode,
                  ),
                  Apptextfield(
                    label: AppStrings.location,
                    controller: locationtexteditingcontoroler,
                    hint: AppStrings.location,
                    prefixicon: Icon(Icons.location_on_outlined),
                  ),
                  Mainbutton(onPressed: () {
                    Navigator.pushNamed(context, ScreenNames.mainscreen);
                  }, text: AppStrings.register),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
