 
import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/textstyle.dart';
  import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_svg/svg.dart';

class CatIcons extends StatelessWidget {
    const CatIcons({
    super.key,required this.title, required this.svgPath,required this.ontab, required this.gradientcolor
  });

  final String title;
  final String svgPath;
  final ontab;
  final  gradientcolor;


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontab,
      child: Column(
        children: [
          Container(
            margin: EdgeInsets.all(AppDimmense.medium),
            height:80 ,
            width: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.all(
                Radius.circular(AppDimmense.medium),
              ),
              gradient: LinearGradient(colors: gradientcolor,
              begin:AlignmentGeometry.topCenter,
              end: AlignmentGeometry.bottomCenter
              )
            ),
            child: SvgPicture.asset(svgPath  ),
                            
          ),
          Text(title, style: LightApptextStyle.titletextstyle,)
        ],
      ),
    );
  }
}