import 'package:flutter/material.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';





void main() {
  runApp(const MainApp());
}


class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return   MaterialApp(
      debugShowCheckedModeBanner: false,
      home:
       Scaffold(
        body: Center(
          child: Image.asset(Assets.png.mainLogo.path),

        ),
      ),
    );
  }
}
