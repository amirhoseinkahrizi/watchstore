import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/constant.dart';
import 'package:flutter_application_1/data/model/user.dart';
import 'package:flutter_application_1/resurs/dimmense.dart';
import 'package:flutter_application_1/utils/imagehandler.dart';
import 'package:flutter_application_1/utils/sharedprefrerences_manager.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:image_picker/image_picker.dart';
part 'registeration_state.dart';

class RegisterationCubit extends Cubit<RegisterationState> {
  RegisterationCubit() : super(RegisterationInitial());
  final Dio _dio = Dio();
  double lat = 0.0;
  double lng = 0.0;
  final Imagehandler imagehandler = Imagehandler();

  Future<void> pickCropImg({
    required ImageSource sorceimg,
    required BuildContext context,
  }) async {
    await imagehandler.pickandcropimage(sorceimg: sorceimg, context: context);
    emit(PickAndCropImagestate());
  }

  PickTheLocation(context) async {
    await showSimplePickerLocation(
      initCurrentUserPosition: UserTrackingOption.withoutUserPosition(
        enableTracking: true,
      ),
      radius: AppDimmense.small,
      isDismissible: true,
      textConfirmPicker: "انتخاب",
      title: "لظفا ادرس خود را انتخاب کنید",
      textCancelPicker: "لفو",

      context: context,
    ).then((value) {
      if (value != null) {
        lat = value.latitude;
        lng = value.longitude;
      }
      emit(PickLocationState(geoPoint: value));
    });
  }

  registeration({required User user}) async {
    final String? token = SharedprefrerencesManager().getString(
      SharedPreferencesconstant.token,
    );
    try {
      emit(LoadingState());

      _dio.options.headers['Authorization'] = "Bearer $token";
      await _dio
          .post(EndPoint.register, data: FormData.fromMap(user.tomap()))
          .then((value) {
            if (value.statusCode == 201) {
              emit(OkResponse());
            } else {
              emit(ErrorState());
            }
          });
    } catch (e) {
      emit(ErrorState());
    }
  }
}
