class ReviewModel {
  final String id;
  final String userName;
  final String? image;
  final double rating;
  final String coment;
  final DateTime createdAt;

  ReviewModel({
    required this.id,
    required this.userName,
    required this.image,
    required this.rating,
    required this.coment,
    required this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
        id: json['id'],
        userName: json['user_name'],
        image: json['image'],
        rating: json['rating'],
        coment: json['coment'],
        createdAt: DateTime.parse(json['createdAt']));
  }
}
