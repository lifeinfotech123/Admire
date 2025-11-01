class WebsiteSetingsData {
  Setting? setting;

  WebsiteSetingsData({this.setting});

  WebsiteSetingsData.fromJson(Map<String, dynamic> json) {
    setting =
    json['setting'] != null ? new Setting.fromJson(json['setting']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.setting != null) {
      data['setting'] = this.setting!.toJson();
    }
    return data;
  }
}

class Setting {
  int? id;
  String? websiteName;
  String? websiteLogo;
  String? favicon;
  String? websiteUrl;
  String? facebookUrl;
  String? twitterUrl;
  String? instagramUrl;
  String? youtubeUrl;
  String? email;
  String? phone;
  String? address;
  String? mapEmbed;
  String? description;
  String? createdAt;
  String? updatedAt;

  Setting(
      {this.id,
        this.websiteName,
        this.websiteLogo,
        this.favicon,
        this.websiteUrl,
        this.facebookUrl,
        this.twitterUrl,
        this.instagramUrl,
        this.youtubeUrl,
        this.email,
        this.phone,
        this.address,
        this.mapEmbed,
        this.description,
        this.createdAt,
        this.updatedAt});

  Setting.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    websiteName = json['website_name'];
    websiteLogo = json['website_logo'];
    favicon = json['favicon'];
    websiteUrl = json['website_url'];
    facebookUrl = json['facebook_url'];
    twitterUrl = json['twitter_url'];
    instagramUrl = json['instagram_url'];
    youtubeUrl = json['youtube_url'];
    email = json['email'];
    phone = json['phone'];
    address = json['address'];
    mapEmbed = json['map_embed'];
    description = json['description'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['website_name'] = this.websiteName;
    data['website_logo'] = this.websiteLogo;
    data['favicon'] = this.favicon;
    data['website_url'] = this.websiteUrl;
    data['facebook_url'] = this.facebookUrl;
    data['twitter_url'] = this.twitterUrl;
    data['instagram_url'] = this.instagramUrl;
    data['youtube_url'] = this.youtubeUrl;
    data['email'] = this.email;
    data['phone'] = this.phone;
    data['address'] = this.address;
    data['map_embed'] = this.mapEmbed;
    data['description'] = this.description;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}
