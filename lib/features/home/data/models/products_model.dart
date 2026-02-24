class ProductsModel {
  final int id;
  final String title, description, imageUrl;
  final num price;

  ProductsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json) {
    return ProductsModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'],
      imageUrl: json['thumbnail'],
    );
  }
}