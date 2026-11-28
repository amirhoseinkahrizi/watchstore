import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/theme.dart';
import 'package:flutter_application_1/routes/routes.dart';
import 'package:flutter_application_1/screens/auth/cubit/auth_cubit.dart';
import 'package:flutter_application_1/screens/auth/enter_phone_number.dart';
import 'package:flutter_application_1/screens/mainscreen/main_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,

        routes: routes,
        // initialRoute: ScreenNames.enterPhoneNumberScreen,
        home: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is LogedinState) {
              return MainScreen();
            } else if (state is LogedOutState) {
              return EnterPhoneNumberScreen();
            } else {
              return EnterPhoneNumberScreen();
            }
          },
        ),
        theme: lightthemedata(),
      ),
    );
  }
}
