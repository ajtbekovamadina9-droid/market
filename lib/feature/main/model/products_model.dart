

class ProductModel {
  final int id;
  final bool isLike;
  final String imageUrl;
  final String name;
  final int price;

  ProductModel({
    required this.id,
    required this.isLike,
    required this.imageUrl,
    required this.name,
    required this.price,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? 'id',
      isLike: json['is_like'] ?? false,
      imageUrl: json['image_url'] ?? 'image_url',
      name: json['name'] ?? 'name',
      price: json['price'] ?? 12,
    );
  }
}