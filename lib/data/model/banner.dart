class Banner {
  int id;
  String title;
  String image;
  DateTime createdAt;
  DateTime updatedAt;

  Banner({
    required this.id,
    required this.title,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Banner.fromjson(Map<String, dynamic> json) {
    return Banner(
      id: json['id'] as int,
      title: json['title'] as String,
      image: json['"image"'] as String,
      createdAt: DateTime.parse(json["created_at"]),
      updatedAt: DateTime.parse(json["updated_at"]),
    );
  }

  Map<String, dynamic> tojson() {
    Map<String, dynamic> data = {};
    data['id'] = id;
    data['title'] = title;
    data['image'] = image;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;

    return data;
  }
}

//  "banner": {
//       "id": 1,
//       "title": "اسلاید 1",
//       "image": "1652882081.jpg",
//       "created_at": "2022-05-18T13:54:41.000000Z",
//       "updated_at": "2022-05-18T13:54:41.000000Z"
//     },
