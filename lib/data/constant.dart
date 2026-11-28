class EndPoint {
  EndPoint._();

  static const String baseurl =
      "https://watchstore.sasansafari.com$versionroute";
  static const String versionroute = "/public/api/v1";
  static const String sendphonenumber = "$baseurl/send_sms";
  static const String checksmscode = "$baseurl/check_sms_code";
  static const String register = "$baseurl/register";
  static const String searchallproductbykey = "$baseurl/all_products/";
  static const String getproductbycategory = "$baseurl/products_by_category/";
  static const String getproductbybrand = "$baseurl/products_by_brand/";
  static const String home = "$baseurl/home";
}

class SortProductByparam {
  static const String getmostvisitedproduct = "/most_viewed_products";
  static const String getmostexpensiveproducts = "/most_expensive_products";
  static const String getcheapestproducts = "/cheapest_products";
  static const String getnewestproducts = "/newest_products";
}

class SharedPreferencesconstant {
  SharedPreferencesconstant._();

  static const String token = "token";
}
