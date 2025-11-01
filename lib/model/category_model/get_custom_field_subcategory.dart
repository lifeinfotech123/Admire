import 'dart:convert';

import 'dart:convert';

class GetCustomFieldSubCategory {
  List<CustomFields>? customFields;

  GetCustomFieldSubCategory({this.customFields});

  GetCustomFieldSubCategory.fromJson(Map<String, dynamic> json) {
    if (json['custom_fields'] != null) {
      customFields = <CustomFields>[];
      json['custom_fields'].forEach((v) {
        customFields!.add(CustomFields.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (customFields != null) {
      data['custom_fields'] = customFields!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CustomFields {
  int? id;
  String? customFieldId;
  int? subCategoryId;
  String? customFieldName;
  String? customFieldType;
  List<String>? customFieldValues;
  String? customFiledImg;
  int? isActive;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  CustomFields({
    this.id,
    this.customFieldId,
    this.subCategoryId,
    this.customFieldName,
    this.customFieldType,
    this.customFieldValues,
    this.customFiledImg,
    this.isActive,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  CustomFields.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    customFieldId = json['custom_field_id']?.toString();
    subCategoryId = _toInt(json['sub_category_id']);
    customFieldName = json['custom_field_name'];
    customFieldType = json['custom_field_type'];

    if (json['custom_field_value'] != null && json['custom_field_value'] is String) {
      try {
        customFieldValues = List<String>.from(jsonDecode(json['custom_field_value']));
      } catch (e) {
        customFieldValues = [];
      }
    } else if (json['custom_field_value'] is List) {
      customFieldValues = List<String>.from(json['custom_field_value'].map((v) => v.toString()));
    } else {
      customFieldValues = [];
    }

    customFiledImg = json['custom_filed_img'];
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
    return {
      'id': id,
      'custom_field_id': customFieldId,
      'sub_category_id': subCategoryId,
      'custom_field_name': customFieldName,
      'custom_field_type': customFieldType,
      'custom_field_value': jsonEncode(customFieldValues),
      'custom_filed_img': customFiledImg,
      'is_active': isActive,
      'deleted_at': deletedAt,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
