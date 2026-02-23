class ProductsItems {
  final String id, title, description, category, imageUrl;
  final num price;

  ProductsItems({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.imageUrl,
  });

  factory ProductsItems.fromJson(Map<String, dynamic> json) {
    return ProductsItems(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      price: json['price'],
      imageUrl: json['image'],
    );
  }
}