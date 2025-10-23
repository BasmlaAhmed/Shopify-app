class StoreModel {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;

  StoreModel({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });

  factory StoreModel.fromJson(Map<String, dynamic> json) {
    return StoreModel(
      id: (json['id'] as num).toInt(),
      title: json['title'] ?? "",
      category: json['category'] ?? "",
      description: json['description'] ?? "",
      price: (json['price'] as num).toDouble(),
      image: json['image'] ?? "",
    );
  }
}
