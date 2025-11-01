class CityLocationModel {
  List<Cities>? cities;

  CityLocationModel({this.cities});

  CityLocationModel.fromJson(Map<String, dynamic> json) {
    if (json['cities'] != null) {
      cities = <Cities>[];
      json['cities'].forEach((v) {
        cities!.add(new Cities.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.cities != null) {
      data['cities'] = this.cities!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
class Cities {
  int? id;
  String? cityId;
  int? stateId;
  String? cityName;
  int? isActive;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Cities({
    this.id,
    this.cityId,
    this.stateId,
    this.cityName,
    this.isActive,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  Cities.fromJson(Map<String, dynamic> json) {
    id = parseToInt(json['id']);
    cityId = json['city_id'];
    stateId = parseToInt(json['state_id']);
    cityName = json['city_name'];
    isActive = parseToInt(json['is_active']);
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['city_id'] = cityId;
    data['state_id'] = stateId;
    data['city_name'] = cityName;
    data['is_active'] = isActive;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }

  int? parseToInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }
}
