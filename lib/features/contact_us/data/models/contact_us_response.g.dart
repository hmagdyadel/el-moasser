// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'contact_us_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContactUsResponse _$ContactUsResponseFromJson(Map<String, dynamic> json) =>
    ContactUsResponse(
      location: json['location'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      socialData: (json['socialData'] as List<dynamic>?)
          ?.map((e) => SocialData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ContactUsResponseToJson(ContactUsResponse instance) =>
    <String, dynamic>{
      'location': ?instance.location,
      'email': ?instance.email,
      'phone': ?instance.phone,
      'socialData': ?instance.socialData,
    };

SocialData _$SocialDataFromJson(Map<String, dynamic> json) => SocialData(
  name: json['name'] as String?,
  pages: (json['pages'] as List<dynamic>?)
      ?.map((e) => SocialPage.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SocialDataToJson(SocialData instance) =>
    <String, dynamic>{'name': ?instance.name, 'pages': ?instance.pages};

SocialPage _$SocialPageFromJson(Map<String, dynamic> json) => SocialPage(
  link: json['link'] as String?,
  name: json['name'] as String?,
  platform: json['platform'] as String?,
);

Map<String, dynamic> _$SocialPageToJson(SocialPage instance) =>
    <String, dynamic>{
      'link': ?instance.link,
      'name': ?instance.name,
      'platform': ?instance.platform,
    };
