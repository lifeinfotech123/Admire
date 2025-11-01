class ProductDetailsModel {
  String? status;
  Product? product;

  ProductDetailsModel({this.status, this.product});

  ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    product =
    json['product'] != null ? new Product.fromJson(json['product']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.product != null) {
      data['product'] = this.product!.toJson();
    }
    return data;
  }
}

class Product {
  int? id;
  String? productId;
  int? userId;
  int? categoryId;
  int? subCategoryId;
  String? productTitle;
  String? productSlugUrl;
  String? productDescription;
  int? productPrice;
  String? thumbnailImage;
  String? otherImages;
  String? phoneNumber;
  String? customFields;
  int? stateId;
  int? cityId;
  int? isActive;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;
  String? userName;
  String? categoryName;
  String? subCategoryName;
  String? stateName;
  String? cityName;
  String? you_tube_link;
  List<CustomFieldsDetails>? customFieldsDetails;

  Product(
      {this.id,
        this.productId,
        this.userId,
        this.categoryId,
        this.subCategoryId,
        this.productTitle,
        this.productSlugUrl,
        this.productDescription,
        this.productPrice,
        this.thumbnailImage,
        this.otherImages,
        this.phoneNumber,
        this.customFields,
        this.stateId,
        this.cityId,
        this.isActive,
        this.deletedAt,
        this.createdAt,
        this.updatedAt,
        this.userName,
        this.categoryName,
        this.subCategoryName,
        this.stateName,
        this.cityName,
        this.customFieldsDetails,this.you_tube_link});

  Product.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    productId = json['product_id']?.toString();
    userId = _toInt(json['user_id']);
    categoryId = _toInt(json['category_id']);
    subCategoryId = _toInt(json['sub_category_id']);
    productTitle = json['product_title'];
    productSlugUrl = json['product_slug_url'];
    productDescription = json['product_description'];
    productPrice = _toInt(json['product_price']);
    thumbnailImage = json['thumbnail_image'];
    otherImages = json['other_images'];
    phoneNumber = json['phone_number'];
    customFields = json['custom_fields'];
    stateId = _toInt(json['state_id']);
    cityId = _toInt(json['city_id']);
    isActive = _toInt(json['is_active']);
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    userName = json['user_name'];
    categoryName = json['category_name'];
    subCategoryName = json['sub_category_name'];
    stateName = json['state_name'];
    cityName = json['city_name'];
    you_tube_link = json['you_tube_link'];

    if (json['custom_fields_details'] != null) {
      customFieldsDetails = <CustomFieldsDetails>[];
      json['custom_fields_details'].forEach((v) {
        customFieldsDetails!.add(CustomFieldsDetails.fromJson(v));
      });
    }
  }
  int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['product_id'] = this.productId;
    data['user_id'] = this.userId;
    data['category_id'] = this.categoryId;
    data['sub_category_id'] = this.subCategoryId;
    data['product_title'] = this.productTitle;
    data['product_slug_url'] = this.productSlugUrl;
    data['product_description'] = this.productDescription;
    data['product_price'] = this.productPrice;
    data['thumbnail_image'] = this.thumbnailImage;
    data['other_images'] = this.otherImages;
    data['phone_number'] = this.phoneNumber;
    data['custom_fields'] = this.customFields;
    data['state_id'] = this.stateId;
    data['city_id'] = this.cityId;
    data['is_active'] = this.isActive;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['user_name'] = this.userName;
    data['category_name'] = this.categoryName;
    data['sub_category_name'] = this.subCategoryName;
    data['state_name'] = this.stateName;
    data['city_name'] = this.cityName;
    data['you_tube_link'] = this.you_tube_link;
    if (this.customFieldsDetails != null) {
      data['custom_fields_details'] =
          this.customFieldsDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CustomFieldsDetails {
  String? name;
  String? image;
  String? value;

  CustomFieldsDetails({this.name, this.image, this.value});

  CustomFieldsDetails.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    image = json['image'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['image'] = this.image;
    data['value'] = this.value;
    return data;
  }
}
