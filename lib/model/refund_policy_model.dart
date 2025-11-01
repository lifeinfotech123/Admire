class RefundPolicyModel {
  String? status;
  RefundPolicy? refundPolicy;

  RefundPolicyModel({this.status, this.refundPolicy});

  RefundPolicyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    refundPolicy = json['refund_policy'] != null
        ? new RefundPolicy.fromJson(json['refund_policy'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.refundPolicy != null) {
      data['refund_policy'] = this.refundPolicy!.toJson();
    }
    return data;
  }
}

class RefundPolicy {
  int? id;
  String? title;
  String? description;
  Null? createdAt;
  String? updatedAt;

  RefundPolicy(
      {this.id, this.title, this.description, this.createdAt, this.updatedAt});

  RefundPolicy.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
