import 'dart:async';
import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/constant.dart';
import 'package:flutter_application_1/utils/sharedprefrerences_manager.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final Dio _dio = Dio();
  Timer? _timer;
  int _startSeconds = 120;

  AuthCubit() : super(AuthInitial());

  void startTimer([int seconds = 120]) {
    _timer?.cancel();
    _startSeconds = seconds;
    emit(TimerTickState(_startSeconds));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_startSeconds == 0) {
        timer.cancel();
        emit(TimerCompletedState());
      } else {
        _startSeconds--;
        emit(TimerTickState(_startSeconds));
      }
    });
  }

  String formatTime(int seconds) {
    int min = seconds ~/ 60;
    int sec = seconds % 60;
    String minutesStr = min.toString().padLeft(2, '0');
    String secondsStr = sec.toString().padLeft(2, '0');
    return '$minutesStr:$secondsStr';
  }

  sendSmsCode(String mobileNumber) async {
    emit(LoadingState());
    await _dio
        .post(EndPoint.sendphonenumber, data: {"mobile": mobileNumber})
        .then((value) {
          try {
            if (value.statusCode == 201) {
              emit(SendState(Number: mobileNumber));
              startTimer(); // شروع مجدد تایمر بعد از ارسال مجدد پیامک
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
        .post(EndPoint.checksmscode, data: {"mobile": mobile, "code": code})
        .then((value) {
          try {
            if (value.statusCode == 201 &&
                value.data["data"]["is_registered"] == false) {
              _timer?.cancel();
              emit(VerifyIsNotRegistredCodeState());
              SharedprefrerencesManager().setstring(
                SharedPreferencesconstant.token,
                value.data["data"]["token"].toString(),
              );

              log(
                "token is:========>>>>${SharedprefrerencesManager().getString(SharedPreferencesconstant.token)}",
              );
              debugPrint(value.data);
            } else if (value.statusCode == 200 &&
                value.data["data"]["is_registered"] == true) {
              _timer?.cancel();
              emit(VerifyIsRegistredCodeState());
              log(
                "token is=======>>>${SharedprefrerencesManager().getString(SharedPreferencesconstant.token)}",
              );
            } else {
              emit(ErrorState());
            }
          } catch (e) {
            emit(ErrorState(errormsg: e));
          }
        });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
