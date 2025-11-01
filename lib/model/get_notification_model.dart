class GetNotificationModel {
  String? status;
  List<Notifications>? notifications;

  GetNotificationModel({this.status, this.notifications});

  GetNotificationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['notifications'] != null) {
      notifications = <Notifications>[];
      json['notifications'].forEach((v) {
        notifications!.add(new Notifications.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.notifications != null) {
      data['notifications'] =
          this.notifications!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Notifications {
  int? id;
  String? notificationId;
  String? senderId;
  String? receiverId;
  String? title;
  String? message;
  Null? deletedAt;
  String? createdAt;
  String? updatedAt;

  Notifications(
      {this.id,
        this.notificationId,
        this.senderId,
        this.receiverId,
        this.title,
        this.message,
        this.deletedAt,
        this.createdAt,
        this.updatedAt});

  Notifications.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    notificationId = json['notification_id'];
    senderId = json['sender_id'];
    receiverId = json['receiver_id'];
    title = json['title'];
    message = json['message'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['notification_id'] = this.notificationId;
    data['sender_id'] = this.senderId;
    data['receiver_id'] = this.receiverId;
    data['title'] = this.title;
    data['message'] = this.message;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
