class MyReviewsModel {
  String? status;
  List<MyReviewsModelReviews>? reviews;

  MyReviewsModel({this.status, this.reviews});

  MyReviewsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['reviews'] != null) {
      reviews = <MyReviewsModelReviews>[];
      json['reviews'].forEach((v) {
        reviews!.add(new MyReviewsModelReviews.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.reviews != null) {
      data['reviews'] = this.reviews!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class MyReviewsModelReviews {
  String? productTitle;
  int? productOwner;
  String? rating;
  String? review;
  String? createdAt;
  String? userId;
  String? userName;

  MyReviewsModelReviews(
      {this.productTitle,
        this.productOwner,
        this.rating,
        this.review,
        this.createdAt,
        this.userId,
        this.userName});

  MyReviewsModelReviews.fromJson(Map<String, dynamic> json) {
    productTitle = json['product_title'];
    productOwner = _toInt(json['product_owner']);
    rating = json['rating'];
    review = json['review'];
    createdAt = json['created_at'];
    userId = json['user_id'];
    userName = json['user_name'];
  }
  int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['product_title'] = this.productTitle;
    data['product_owner'] = this.productOwner;
    data['rating'] = this.rating;
    data['review'] = this.review;
    data['created_at'] = this.createdAt;
    data['user_id'] = this.userId;
    data['user_name'] = this.userName;
    return data;
  }
}
