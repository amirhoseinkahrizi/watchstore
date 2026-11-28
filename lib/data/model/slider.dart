class Slider {
  String id;
  String title;
  String image;

  Slider({required this.id, required this.title, required this.image});

  factory Slider.fromjson(Map<String, dynamic> json) {
    return Slider(
      id: json["id"] as String,
      title: json['title'] as String,
      image: json['image'] as String,
    );
  }
}
