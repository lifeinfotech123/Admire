class Review {
  final String userName;
  final double rating;
  final String review;
  final DateTime createdAt;

  Review({
    required this.userName,
    required this.rating,
    required this.review,
    required this.createdAt,
  });

  factory Review.fromJson(Map<String, dynamic> json) {
    return Review(
      userName: json['user_name'],
      rating: double.parse(json['rating']),
      review: json['review'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
