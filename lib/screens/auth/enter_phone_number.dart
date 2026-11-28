import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:flutter_application_1/routes/screen_names.dart';
import 'package:flutter_application_1/screens/auth/cubit/auth_cubit.dart';
import 'package:flutter_application_1/widget/app_text_field.dart';
import 'package:flutter_application_1/widget/main_button.dal.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EnterPhoneNumberScreen extends StatelessWidget {
  const EnterPhoneNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController sendotpcodeController =
        TextEditingController();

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
            BlocConsumer<AuthCubit, AuthState>(
              listener: (context, state) {
                if (state is SendState) {
                  Navigator.pushNamed(
                    context,
                    ScreenNames.verifyCodeScreen,
                    arguments: state.Number,
                  );
                } else if (state is ErrorState) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("خطای کسشعر", textAlign: TextAlign.right),
                      backgroundColor: Colors.amberAccent,
                      duration: Duration(seconds: 1),
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is LoadingState) {
                  return Center(child: CircularProgressIndicator());
                } else {
                  return Mainbutton(
                    onPressed: () {
                      BlocProvider.of<AuthCubit>(
                        context,
                      ).sendSmsCode(sendotpcodeController.text);
                    },
                    text: AppStrings.next,
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
