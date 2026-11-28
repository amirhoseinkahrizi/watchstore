import 'dart:convert';

class User {
  final String name;
  final String phone;
  final String address;
  final String postalcode;
  final double lat;
  final double lng;
  final Image;

  User({
    required this.name,
    required this.phone,
    required this.address,
    required this.postalcode,
    required this.lat,
    required this.lng,
    required this.Image,
  });

  Map<String, dynamic> tomap() {
    return {
      "name": name,
      "phone": phone,
      "address": address,
      "postal_code": postalcode,
      "lat": lat,
      "lng": lng,
      "image": Image,
    };
  }

  factory User.fromjson(String json) {
    Map<String, dynamic> map = jsonDecode(json);
    return User(
      name: map["name"],
      phone: map["phone"],
      address: map["address"],
      postalcode: map["postal_code"],
      lat: map["lat"],
      lng: map["lng"],
      Image: map["image"],
    );
  }
}
