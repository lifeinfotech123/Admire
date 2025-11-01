class CarousalImagesModel {
  String? status;
  List<Slides>? slides;

  CarousalImagesModel({this.status, this.slides});

  CarousalImagesModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['slides'] != null) {
      slides = <Slides>[];
      json['slides'].forEach((v) {
        slides!.add(new Slides.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.slides != null) {
      data['slides'] = this.slides!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Slides {
  int? id;
  String? sliderImage;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  Slides(
      {this.id,
        this.sliderImage,
        this.deletedAt,
        this.createdAt,
        this.updatedAt});

  Slides.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    sliderImage = json['slider_image'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['slider_image'] = this.sliderImage;
    data['deleted_at'] = this.deletedAt;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
