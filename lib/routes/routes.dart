import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/routes/screen_names.dart';
import 'package:flutter_application_1/screens/get_otp_screen.dart';
import 'package:flutter_application_1/screens/mainscreen/main_screen.dart';
import 'package:flutter_application_1/screens/mainscreen/product_list_screen.dart';
import 'package:flutter_application_1/screens/mainscreen/product_single_screen.dart';
import 'package:flutter_application_1/screens/register_sreen.dart';
import 'package:flutter_application_1/screens/send_otp_screen.dart';

Map<String, Widget Function(BuildContext)> routes = {
  ScreenNames.root: (context) => SendOtpScreen(),
  ScreenNames.getOtpScreen: (context) => GetOtpScreen(),
  ScreenNames.registerSreen: (context) => RegisterScreen(),
  ScreenNames.mainscreen:(context)=>MainScreen(),
  ScreenNames.productListScreen:(context)=>ProductListScreen(),
  ScreenNames.productSingleScreen:(context)=>ProductSingleScreen()


};
