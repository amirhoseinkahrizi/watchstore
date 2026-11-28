import 'package:dio/dio.dart';
import 'package:flutter_application_1/data/constant.dart';
import 'package:flutter_application_1/data/model/repo/product_repo.dart';
import 'package:flutter_application_1/resurs/product_data_src.dart';

class ProductRepoTest {
  final _productrepo = Productrepo(RemoteProductDataSrc(Dio()));

  getproductsorted() async => await _productrepo.getallproductbsortbyparam(
    SortProductByparam.getmostexpensiveproducts,
  );
}
