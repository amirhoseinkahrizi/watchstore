import 'package:flutter_application_1/data/model/product.dart';
import 'package:flutter_application_1/resurs/product_data_src.dart';

abstract class IProductRepo {
  Future<List<Product>> searchallproductbykey(String key);
  Future<List<Product>> getallproductbyctegory(int id);
  Future<List<Product>> getallproductbsortbybrand(int id);
  Future<List<Product>> getallproductbsortbyparam(String param);
}

class Productrepo implements IProductRepo {
  final IProductDatasrc _iProductDatasrc;
  Productrepo(this._iProductDatasrc);
  @override
  Future<List<Product>> getallproductbsortbybrand(int id) =>
      _iProductDatasrc.getallproductbsortbybrand(id);

  @override
  Future<List<Product>> getallproductbsortbyparam(String param) =>
      _iProductDatasrc.getallproductbsortbyparam(param);
  @override
  Future<List<Product>> getallproductbyctegory(int id) =>
      _iProductDatasrc.getallproductbyctegory(id);

  @override
  Future<List<Product>> searchallproductbykey(String key) =>
      _iProductDatasrc.searchallproductbykey(key);
}
