class UserDetailsModel {
  String? status;
  User? user;

  UserDetailsModel({this.status, this.user});

  UserDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? id;
  String? userId;
  String? name;
  String? email;
  String? mobileNumber;
  String? address;
  String? userImage;
  int? stateId;
  int? cityId;
  String? emailVerifiedAt;
  String? planId;
  int? productLimit;
  String? expiredAt;
  String? planPurchaseAt;
  String? paymentId;
  int? isExpire;
  String? fcmToken;
  String? createdAt;
  String? updatedAt;

  User(
      {this.id,
        this.userId,
        this.name,
        this.email,
        this.mobileNumber,
        this.address,
        this.userImage,
        this.stateId,
        this.cityId,
        this.emailVerifiedAt,
        this.planId,
        this.productLimit,
        this.expiredAt,
        this.planPurchaseAt,
        this.paymentId,
        this.isExpire,
        this.fcmToken,
        this.createdAt,
        this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    userId = json['user_id']?.toString();
    name = json['name'];
    email = json['email'];
    mobileNumber = json['mobile_number'];
    address = json['address'];
    userImage = json['user_image'];
    stateId = _toInt(json['state_id']);
    cityId = _toInt(json['city_id']);
    emailVerifiedAt = json['email_verified_at'];
    planId = json['plan_id']?.toString();
    productLimit = _toInt(json['product_limit']);
    expiredAt = json['expired_at'];
    planPurchaseAt = json['plan_purchase_at'];
    paymentId = json['payment_id']?.toString();
    isExpire = _toInt(json['is_expire']);
    fcmToken = json['fcm_token'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
  int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['user_id'] = this.userId;
    data['name'] = this.name;
    data['email'] = this.email;
    data['mobile_number'] = this.mobileNumber;
    data['address'] = this.address;
    data['user_image'] = this.userImage;
    data['state_id'] = this.stateId;
    data['city_id'] = this.cityId;
    data['email_verified_at'] = this.emailVerifiedAt;
    data['plan_id'] = this.planId;
    data['product_limit'] = this.productLimit;
    data['expired_at'] = this.expiredAt;
    data['plan_purchase_at'] = this.planPurchaseAt;
    data['payment_id'] = this.paymentId;
    data['is_expire'] = this.isExpire;
    data['fcm_token'] = this.fcmToken;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
