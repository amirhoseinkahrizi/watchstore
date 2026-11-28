import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/constant.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final Dio _dio = Dio();

  AuthCubit() : super(AuthInitial());

  sendSmsCode(String mobileNumber) async {
    emit(LoadingState());
    await _dio
        .post(EndPoint.sendphonenumber, data: {"mobile": mobileNumber})
        .then((value) {
          try {
            if (value.statusCode == 201) {
              emit(SendState(Number: mobileNumber));
              debugPrint(value.data.toString());
              log(value.data.toString(), name: "****اطلاعات اینجاست****");
            } else {
              emit(ErrorState());
            }
          } catch (e) {
            emit(ErrorState(errormsg: e));
          }
        });
  }

  verifyCode(String mobile, String code) async {
    await _dio
        .post(EndPoint.checksmscode, data: {"mobile": mobile ,"code":code})
        .then((value) {
          try {
            if (value.statusCode == 201 &&
                value.data["data"]["is_registered"]==false  ) {
              emit(VerifyIsNotRegistredCodeState());
              debugPrint(value.data);
            } else if (value.statusCode == 200 &&
                value.data["data"]["is_registered"] == true) {
              emit(VerifyIsRegistredCodeState());
            }
            else {emit(ErrorState());}
          } catch (e) {
            emit(ErrorState(errormsg: e));
          }
        });
  }
}
