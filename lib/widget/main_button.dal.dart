

import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/buttonstyle.dart';

class Mainbutton extends StatelessWidget {
  void Function () onPressed ;
    String text;
    Mainbutton({super.key, required this.onPressed , required this.text});

  @override
  Widget build(BuildContext context) {
    Size size =MediaQuery.of(context).size;
    return SizedBox(

        height: size.height*.07,
            width: size.width*.75,
      child: ElevatedButton(onPressed:onPressed,
      style:Appbuttonstyle.appbuttonStyle, child: Text(text)
      ,

      ),

    );
  }
}