import 'package:freezed_annotation/freezed_annotation.dart';

part 'contact_us_response.g.dart';

@JsonSerializable(includeIfNull: false)
class ContactUsResponse {
  String? location;
  String? email;
  String? phone;
  List<SocialData>? socialData;

  ContactUsResponse({
    this.location,
    this.email,
    this.phone,
    this.socialData,
  });

  Map<String, dynamic> toJson() => _$ContactUsResponseToJson(this);

  factory ContactUsResponse.fromJson(Map<String, dynamic> json) =>
      _$ContactUsResponseFromJson(json);
}

@JsonSerializable(includeIfNull: false)
class SocialData {
  String? name;
  List<SocialPage>? pages;

  SocialData({
    this.name,
    this.pages,
  });

  Map<String, dynamic> toJson() => _$SocialDataToJson(this);

  factory SocialData.fromJson(Map<String, dynamic> json) =>
      _$SocialDataFromJson(json);
}

@JsonSerializable(includeIfNull: false)
class SocialPage {
  String? link;
  String? name;
  String? platform;

  SocialPage({
    this.link,
    this.name,
    this.platform,
  });

  Map<String, dynamic> toJson() => _$SocialPageToJson(this);

  factory SocialPage.fromJson(Map<String, dynamic> json) =>
      _$SocialPageFromJson(json);
}