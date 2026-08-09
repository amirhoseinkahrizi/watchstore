import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/theme.dart';
 import 'package:flutter_application_1/screens/mainscreen/product_single_screen.dart';
 
  




void main() {
  runApp(const MainApp());
}


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return   MaterialApp(
      debugShowCheckedModeBanner: false,
    //    initialRoute:ScreenNames.root ,
    //  routes:routes ,
    home: ProductSingleScreen(),
  
        theme: lightthemedata(),
    );
  }
}
 
 