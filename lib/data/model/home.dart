import 'package:flutter_application_1/data/model/banner.dart';
import 'package:flutter_application_1/data/model/category.dart';
import 'package:flutter_application_1/data/model/product.dart';
import 'package:flutter_application_1/data/model/slider.dart';

class Home {
  List<Slider> sliders;
  List<Product> newestproduct;
  List<Product> mostseleerproducts;
  List<Product> amazingproducts;
  List<Categorys> categoryies;
  Banner banner;

  Home({
    required this.sliders,
    required this.newestproduct,
    required this.mostseleerproducts,
    required this.amazingproducts,
    required this.categoryies,
    required this.banner,
  });

  factory Home.fromjson(Map<String, dynamic> json) {
    return Home(
      sliders: (json['sliders'] as List<dynamic>)
          .map((e) => Slider.fromjson(json))
          .toList(),
      newestproduct: (json['newest_products'] as List<dynamic>)
          .map((e) => Product.fromjson(json: json))
          .toList(),
      mostseleerproducts: (json['most_seller_products'] as List<dynamic>)
          .map((e) => Product.fromjson(json: json))
          .toList(),
      amazingproducts: (json['amazing_products'] as List<dynamic>)
          .map((e) => Product.fromjson(json: json))
          .toList(),
      categoryies: (json['categories'] as List<dynamic>)
          .map((e) => Categorys.fromjson(json))
          .toList(),
      banner: Banner.fromjson(json['banner']),
    );
  }
}
