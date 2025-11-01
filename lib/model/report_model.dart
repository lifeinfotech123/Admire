class GetReportModel {
  String? status;
  List<ReportReasons>? reportReasons;

  GetReportModel({this.status, this.reportReasons});

  GetReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['report_reasons'] != null) {
      reportReasons = <ReportReasons>[];
      json['report_reasons'].forEach((v) {
        reportReasons!.add(new ReportReasons.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.reportReasons != null) {
      data['report_reasons'] =
          this.reportReasons!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReportReasons {
  int? id;
  String? reportReasonDescription;
  Null? deletedAt;
  String? createdAt;
  String? updatedAt;

  ReportReasons(
      {this.id,
        this.reportReasonDescription,
        this.deletedAt,
        this.createdAt,
        this.updatedAt});

  ReportReasons.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    reportReasonDescription = json['report_reason_description'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['report_reason_description'] = this.reportReasonDescription;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
