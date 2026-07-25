
import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/textstyle.dart';
import 'package:flutter_application_1/resurs/string.dart';

class RegisterAppBar extends StatelessWidget implements PreferredSize {
  const RegisterAppBar({
    super.key,
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(preferredSize: Size(size.width, size.height*.1), child:  Row(
       children: [
      IconButton(onPressed:()=>Navigator.pop(context), icon:  Icon(Icons.arrow_back_outlined)),
           Text(AppStrings.register,style: LightApptextStyle.titletextstyle,)
      ],
    ));
  }
  
  @override
  // TODO: implement child
   
  @override
   Size get preferredSize =>Size.fromHeight(size.height*.1);
   
     @override
     // TODO: implement child
     Widget get child => throw UnimplementedError();
}
