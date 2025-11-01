class CategoryModel {
  List<Categories>? categories;

  CategoryModel({this.categories});

  CategoryModel.fromJson(Map<String, dynamic> json) {
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(new Categories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.categories != null) {
      data['categories'] = this.categories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Categories {
  int? id;
  String? categoryId;
  String? categoryName;
  String? categorySlugUrl;
  String? categoryImage;
  int? isActive;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Categories(
      {this.id,
        this.categoryId,
        this.categoryName,
        this.categorySlugUrl,
        this.categoryImage,
        this.isActive,
        this.deletedAt,
        this.createdAt,
        this.updatedAt});

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'] is int ? json['id'] : int.tryParse(json['id'].toString());
    categoryId = json['category_id']?.toString();
    categoryName = json['category_name'];
    categorySlugUrl = json['category_slug_url'];
    categoryImage = json['category_image'];
    isActive = json['is_active'] is int ? json['is_active'] : int.tryParse(json['is_active'].toString());
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['category_id'] = this.categoryId;
    data['category_name'] = this.categoryName;
    data['category_slug_url'] = this.categorySlugUrl;
    data['category_image'] = this.categoryImage;
    data['is_active'] = this.isActive;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
