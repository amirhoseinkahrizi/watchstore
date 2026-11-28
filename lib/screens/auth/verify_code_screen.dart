 
 
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/routes/screen_names.dart';
import 'package:flutter_application_1/screens/auth/cubit/auth_cubit.dart';
import 'package:flutter_application_1/widget/app_text_field.dart';
import 'package:flutter_application_1/widget/main_button.dal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  @override
  void initState() {
    super.initState();
        starttimer();

  }

  TextEditingController sendotpcodecontoroller = TextEditingController();

  late Timer _timer;
   int start = 120;


  starttimer (){
    const onesec=Duration(seconds: 1);
  _timer=Timer.periodic(Duration(seconds: 1),  (timer) {
       setState(() {
        if (start == 0) {
          _timer.cancel();
          Navigator.of(context).pop();
        } else {
          start--;
        }
      });
    }
  );
  }
 
  String formattime(int times) {
    int min = times ~/ 60;
    int sec = times % 60;

    String minuts = min.toString().padLeft(2, '0');
    String secounds = sec.toString().padLeft(2, '0');

    return '$minuts:$secounds';
  }

  @override
  Widget build(BuildContext context) {
    final mobileNumberArg = ModalRoute.of(
      context,
    )!.settings.arguments.toString();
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
                  mobileNumberArg,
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
                prefixtext: formattime(start),
                hint: AppStrings.hintVerificationCode,
              ),
              AppDimmense.large.height,

              BlocConsumer<AuthCubit, AuthState>(
                listener: (context, state) {
                  if (state is VerifyIsNotRegistredCodeState) {
                    Navigator.popAndPushNamed(
                      context,
                      ScreenNames.registerSreen,
                    );
                  } else if (state is VerifyIsRegistredCodeState) {
                    Navigator.popAndPushNamed(context, ScreenNames.mainscreen);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "بازم خطای کسشعر",
                          textAlign: TextAlign.right,
                        ),
                        duration: Duration(seconds: 1),
                        backgroundColor: Colors.deepOrange,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return Mainbutton(
                    onPressed: () {
                      BlocProvider.of<AuthCubit>(context).verifyCode(
                        mobileNumberArg.toString(),
                        sendotpcodecontoroller.text,
                      );
                    },
                    text: AppStrings.enterVerificationCode,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
