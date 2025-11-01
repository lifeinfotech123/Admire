class TransitionHistoryModel {
  String? status;
  List<Transactions>? transactions;

  TransitionHistoryModel({this.status, this.transactions});

  TransitionHistoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['transactions'] != null) {
      transactions = <Transactions>[];
      json['transactions'].forEach((v) {
        transactions!.add(new Transactions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.transactions != null) {
      data['transactions'] = this.transactions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Transactions {
  int? id;
  String? paymentTransactionId;
  String? paymentId;
  String? userId;
  String? planId;
  int? amount;
  String? paymentGateway;
  String? createdAt;
  String? updatedAt;
  String? name;

  Transactions(
      {this.id,
        this.paymentTransactionId,
        this.paymentId,
        this.userId,
        this.planId,
        this.amount,
        this.paymentGateway,
        this.createdAt,
        this.updatedAt,
        this.name});

  Transactions.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    paymentTransactionId = json['payment_transaction_id'];
    paymentId = json['payment_id'];
    userId = json['user_id'];
    planId = json['plan_id'];
    amount = _toInt(json['amount']);
    paymentGateway = json['payment_gateway'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    name = json['name'];
  }

  int? _toInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value);
    return null;
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['payment_transaction_id'] = this.paymentTransactionId;
    data['payment_id'] = this.paymentId;
    data['user_id'] = this.userId;
    data['plan_id'] = this.planId;
    data['amount'] = this.amount;
    data['payment_gateway'] = this.paymentGateway;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['name'] = this.name;
    return data;
  }
}
