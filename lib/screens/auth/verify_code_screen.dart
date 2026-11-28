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

class VerifyCodeScreen extends StatelessWidget {
  VerifyCodeScreen({super.key});

  final TextEditingController sendotpcodecontoroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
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

              // نمایش تایمر
              BlocBuilder<AuthCubit, AuthState>(
                buildWhen: (previous, current) =>
                    current is TimerTickState || current is TimerCompletedState,
                builder: (context, state) {
                  String timertext = "02:00";
                  if (state is TimerTickState) {
                    // مقداردهی مجدد متغیر اصلی بدون تعریف کلمه کلیدی String
                    timertext = authCubit.formatTime(state.remainingSeconds);
                  } else if (state is TimerCompletedState) {
                    timertext = "00:00";
                  }

                  return Apptextfield(
                    label: AppStrings.enterVerificationCode,
                    controller: sendotpcodecontoroller,
                    prefixtext: timertext,
                    hint: AppStrings.hintVerificationCode,
                  );
                },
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
                  } else if (state is TimerCompletedState) {
                    Navigator.pop(context);
                  } else if (state is ErrorState) {
                    // مدیریت خطاهای واقعی (نه تیک خوردن تایمر!)
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "خطایی رخ داده است",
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
                      authCubit.verifyCode(
                        mobileNumberArg,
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
