import 'package:dio/dio.dart';
import 'package:flutter_application_1/data/constant.dart';
import 'package:flutter_application_1/data/model/home.dart';
import 'package:flutter_application_1/utils/httpvalidator.dart';

abstract class IHomeDataSrc {
  Future<Home> getHome();
}

class HomeRemoteDataSrc implements IHomeDataSrc {
  final Dio _httpclient;

  HomeRemoteDataSrc(this._httpclient);

  @override
  Future<Home> getHome() async {
    final Home home;

    final response = await _httpclient.get(EndPoint.home);
    HttpValidatorExeption.isvalidateCode(
      statusCode: response.statusCode!,
      msg: response.statusMessage!,
    );
    home = Home.fromjson(response.data['home']);
    return home;
  }
}
