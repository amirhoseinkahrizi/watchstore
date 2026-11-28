import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class Imagehandler {
  XFile? _file;
  Future<void> pickandcropimage({
    required ImageSource sorceimg,
    required BuildContext context,
  }) async {
    try {
      final imgxfile = await ImagePicker().pickImage(source: sorceimg);
      if (imgxfile == null) return;

      final image = imgxfile;
      _file = await _copimage(inoutpicture: image, context: context);
    } catch (e) {
      log("erorr of imagepicker is$e");
    }
  }

  Future<XFile?> _copimage({
    required XFile inoutpicture,
    required BuildContext context,
  }) async {
    try {
      CroppedFile? imagecroped = await ImageCropper().cropImage(
        sourcePath: inoutpicture.path,
      );
      if (imagecroped == null) {
        return null;
      } else {
        return XFile(imagecroped.path);
      }
    } catch (e) {
      log("erorr of imagecroper is$e");
    }
    return null;
  }

  XFile? get getimage => _file;
}
