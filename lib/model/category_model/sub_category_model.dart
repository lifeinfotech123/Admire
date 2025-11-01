class SubCategoryModel {
  List<SubCategories>? subCategories;

  SubCategoryModel({this.subCategories});

  SubCategoryModel.fromJson(Map<String, dynamic> json) {
    if (json['sub_categories'] != null) {
      subCategories = <SubCategories>[];
      json['sub_categories'].forEach((v) {
        subCategories!.add(new SubCategories.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.subCategories != null) {
      data['sub_categories'] =
          this.subCategories!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class SubCategories {
  int? id;
  String? subCategoryId;
  int? categoryId;
  String? subCategoryName;
  String? subCategoryImage;
  String? subCategorySlugUrl;
  int? isActive;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  SubCategories(
      {this.id,
        this.subCategoryId,
        this.categoryId,
        this.subCategoryName,
        this.subCategoryImage,
        this.subCategorySlugUrl,
        this.isActive,
        this.deletedAt,
        this.createdAt,
        this.updatedAt});

  SubCategories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    subCategoryId = json['sub_category_id'];
    categoryId = json['category_id'];
    subCategoryName = json['sub_category_name'];
    subCategoryImage = json['sub_category_image'];
    subCategorySlugUrl = json['sub_category_slug_url'];
    isActive = json['is_active'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['sub_category_id'] = this.subCategoryId;
    data['category_id'] = this.categoryId;
    data['sub_category_name'] = this.subCategoryName;
    data['sub_category_image'] = this.subCategoryImage;
    data['sub_category_slug_url'] = this.subCategorySlugUrl;
    data['is_active'] = this.isActive;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
