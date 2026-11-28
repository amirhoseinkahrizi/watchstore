import 'package:dio/dio.dart';
import 'package:flutter_application_1/data/model/home.dart';
import 'package:flutter_application_1/resurs/home_data_src.dart';

abstract class IHomeRepo {
  Future<Home> gethome();
}

class HomeRepo implements IHomeRepo {
  final IHomeDataSrc _homeDataSrc;

  HomeRepo(this._homeDataSrc);
  @override
  Future<Home> gethome() => _homeDataSrc.getHome();

  final homeRemo = HomeRepo(HomeRemoteDataSrc(Dio()));
}
