class SelectStateModel {
  List<States>? states;

  SelectStateModel({this.states});

  SelectStateModel.fromJson(Map<String, dynamic> json) {
    if (json['states'] != null) {
      states = <States>[];
      json['states'].forEach((v) {
        states!.add(new States.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.states != null) {
      data['states'] = this.states!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class States {
  int? id;
  String? stateId;
  String? stateName;
  int? isActive;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  States(
      {this.id,
        this.stateId,
        this.stateName,
        this.isActive,
        this.deletedAt,
        this.createdAt,
        this.updatedAt});

  int? parseToInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }

  States.fromJson(Map<String, dynamic> json) {
    id = parseToInt(json['id']);
    stateId = json['state_id'];
    stateName = json['state_name'];
    isActive = parseToInt(json['is_active']);
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['state_id'] = this.stateId;
    data['state_name'] = this.stateName;
    data['is_active'] = this.isActive;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
