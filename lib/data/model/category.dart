class Categorys {
  int id;
  String title;
  String image;

  Categorys({required this.id, required this.title, required this.image});

  factory Categorys.fromjson(Map<String, dynamic> json) {
    return Categorys(
      id: json['id'] as int,
      title: json['title'] as String,
      image: json['image'] as String,
    );
  }

  Map<String, dynamic> tojson() {
    Map<String, dynamic> data = {};
    data['id'] = id;
    data['title'] = title;
    data['image'] = image;
    return data;
  }
}
