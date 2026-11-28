import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/component/extentions.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/resurs/string.dart';
import 'package:image_picker/image_picker.dart';

class Appavatar extends StatelessWidget {
  Appavatar({super.key, required this.ontab, required this.img});
  VoidCallback ontab;
  XFile? img;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: ontab,
          child: SizedBox(
            height: 90,
            width: 90,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppDimmense.large * 2),

              child: img == null
                  ? Image.asset(Assets.png.avatar.path)
                  : FutureBuilder<Uint8List>(
                      future: img!.readAsBytes(),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          return Image.memory(snapshot.data!);
                        } else {
                          return Center(child: CircularProgressIndicator());
                        }
                      },
                    ),
            ),
          ),
        ),
        AppDimmense.medium.height,

        Text(AppStrings.chooseProfileImage),
      ],
    );
  }
}
