import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/theme.dart';
import 'package:flutter_application_1/routes/routes.dart';
import 'package:flutter_application_1/screens/auth/cubit/auth_cubit.dart';
import 'package:flutter_application_1/screens/auth/enter_phone_number.dart';
import 'package:flutter_application_1/screens/mainscreen/homescreen.dart';
import 'package:flutter_application_1/screens/register/register_sreen.dart';
import 'package:flutter_application_1/utils/sharedprefrerences_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedprefrerencesManager().init();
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
        // initialRoute: ScreenNames.root,
        routes: routes,
        home: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            if (state is VerifyIsNotRegistredCodeState) {
              return RegisterScreen();
            } else if (state is VerifyIsRegistredCodeState) {
              return HomeScreen();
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
