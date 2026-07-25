import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';

class Apptextfield extends StatelessWidget {
  String label;
  TextEditingController controller;
  Widget prefixicon;
  String hint;
  String prefixtext;

  TextInputType? textInputType;
  TextAlign textAlign;
  Apptextfield({
    super.key,
    required this.label,
    required this.controller,
    this.prefixicon = const SizedBox(),
    this.hint = "",
    this.textInputType,
    this.prefixtext = "",
    this.textAlign = TextAlign.center,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(AppDimmense.medium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          SizedBox(
              width: size.width*.80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text(prefixtext,style: LightApptextStyle.titletextstyle,), Text(label,style: LightApptextStyle.titletextstyle)],
            ),
            
          ),
          AppDimmense.small.height,
          SizedBox(
             height: size.height*.07,
              width: size.width*.80,
            child: TextField(
              controller: controller,
               
              decoration: InputDecoration(prefixIcon: prefixicon, hintText: hint ,hintStyle: LightApptextStyle.hinttextstyle),
              textAlign: textAlign,
              keyboardType: textInputType,
              
            ),
          ),
        ],
      ),
    );
  }
}
