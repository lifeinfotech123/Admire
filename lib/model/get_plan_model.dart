class GetPlanModel {
  List<Plans>? plans;

  GetPlanModel({this.plans});

  GetPlanModel.fromJson(Map<String, dynamic> json) {
    if (json['plans'] != null) {
      plans = <Plans>[];
      json['plans'].forEach((v) {
        plans!.add(new Plans.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.plans != null) {
      data['plans'] = this.plans!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Plans {
  int? id;
  String? planId;
  String? planName;
  int? planPrice;
  String? planSlugUrl;
  String? planImage;
  int? vaildDays;
  int? itemLimit;
  int? isActive;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Plans(
      {this.id,
        this.planId,
        this.planName,
        this.planPrice,
        this.planSlugUrl,
        this.planImage,
        this.vaildDays,
        this.itemLimit,
        this.isActive,
        this.deletedAt,
        this.createdAt,
        this.updatedAt});

  Plans.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    planId = json['plan_id']?.toString();
    planName = json['plan_name'];
    planPrice = _toInt(json['plan_price']);
    planSlugUrl = json['plan_slug_url'];
    planImage = json['plan_image'];
    vaildDays = _toInt(json['vaild_days']);
    itemLimit = _toInt(json['item_limit']);
    isActive = _toInt(json['is_active']);
    deletedAt = json['deleted_at'];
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
    data['plan_id'] = this.planId;
    data['plan_name'] = this.planName;
    data['plan_price'] = this.planPrice;
    data['plan_slug_url'] = this.planSlugUrl;
    data['plan_image'] = this.planImage;
    data['vaild_days'] = this.vaildDays;
    data['item_limit'] = this.itemLimit;
    data['is_active'] = this.isActive;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
