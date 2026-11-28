import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter_application_1/data/constant.dart';
import 'package:flutter_application_1/data/model/product.dart';
import 'package:flutter_application_1/utils/httpvalidator.dart';

abstract class IProductDatasrc {
  Future<List<Product>> searchallproductbykey(String key);
  Future<List<Product>> getallproductbyctegory(int id);
  Future<List<Product>> getallproductbsortbybrand(int id);
  Future<List<Product>> getallproductbsortbyparam(String param);
}

class RemoteProductDataSrc implements IProductDatasrc {
  final Dio httpclientrequest;
  RemoteProductDataSrc(this.httpclientrequest);

  @override
  Future<List<Product>> getallproductbyctegory(int id) async {
    List<Product> products = [];

    final response = await httpclientrequest.get(
      EndPoint.getproductbycategory + id.toString(),
    );
    HttpValidatorExeption.isvalidateCode(
      statusCode: response.statusCode!,
      msg: response.statusMessage!,
    );
    for (var element in response.data["all_products"]['data'] as List) {
      products.add(Product.fromjson(json: element));
    }
    return products;
  }

  @override
  Future<List<Product>> getallproductbsortbyparam(String param) async {
    List<Product> products = [];

    final response = await httpclientrequest.get(EndPoint.baseurl + param);
    HttpValidatorExeption.isvalidateCode(
      statusCode: response.statusCode!,
      msg: response.statusMessage!,
    );
    for (var element in response.data["all_products"]['data'] as List) {
      products.add(Product.fromjson(json: element));
      log(response.toString());
    }
    return products;
  }

  @override
  Future<List<Product>> searchallproductbykey(String key) async {
    List<Product> products = [];

    final response = await httpclientrequest.get(
      EndPoint.searchallproductbykey + key,
    );
    HttpValidatorExeption.isvalidateCode(
      statusCode: response.statusCode!,
      msg: response.statusMessage!,
    );
    for (var element in response.data["all_products"]['data'] as List) {
      products.add(Product.fromjson(json: element));
    }
    return products;
  }

  @override
  Future<List<Product>> getallproductbsortbybrand(int id) async {
    List<Product> products = [];

    final response = await httpclientrequest.get(
      EndPoint.getproductbybrand + id.toString(),
    );
    HttpValidatorExeption.isvalidateCode(
      statusCode: response.statusCode!,
      msg: response.statusMessage!,
    );
    for (var element in response.data["all_products"]['data'] as List) {
      products.add(Product.fromjson(json: element));
    }
    return products;
  }
}
