import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/routes/screen_names.dart';
import 'package:flutter_application_1/screens/auth/verify_code_screen.dart';
import 'package:flutter_application_1/screens/mainscreen/main_screen.dart';
import 'package:flutter_application_1/screens/mainscreen/product_list_screen.dart';
import 'package:flutter_application_1/screens/mainscreen/product_single_screen.dart';
import 'package:flutter_application_1/screens/register/register_sreen.dart';
import 'package:flutter_application_1/screens/auth/enter_phone_number.dart';

Map<String, Widget Function(BuildContext)> routes = {
  ScreenNames.enterPhoneNumberScreen: (context) => EnterPhoneNumberScreen(),
  ScreenNames.verifyCodeScreen: (context) => VerifyCodeScreen(),
  ScreenNames.registerSreen: (context) => RegisterScreen(),
  ScreenNames.mainscreen: (context) => MainScreen(),
  ScreenNames.productListScreen: (context) => ProductListScreen(),
  ScreenNames.productSingleScreen: (context) => ProductSingleScreen(),
};
