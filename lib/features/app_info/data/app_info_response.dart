import 'package:json_annotation/json_annotation.dart';

import '../../../core/models/name_model.dart';

part 'app_info_response.g.dart';

@JsonSerializable()
class AppInfoModel {
  String? id;
  String? code;
  Name? descriptions;
  String? parentId;
  AppInfoMetaDataModel? metadata;
  bool? active;

  AppInfoModel({this.id,this.code,this.descriptions,this.parentId,this.metadata,this.active});

  factory AppInfoModel.fromJson(Map<String, dynamic> json) =>
      _$AppInfoModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppInfoModelToJson(this);

}

@JsonSerializable()
class AppInfoMetaDataModel {
  bool? appStatus;

  String? appVersion;

  bool? majorUpdate;

  bool? appUpdate;

  @JsonKey(name: "forceLogout")
  bool? eraseData;


  bool? userBan;


  bool? isVerified;




  OfferModel? offer;


  AppInfoMetaDataModel(
      {this.appStatus,
      this.appVersion,
      this.appUpdate,
      this.majorUpdate,
      this.userBan,
      this.isVerified,
      this.eraseData,
      this.offer,
      });

  factory AppInfoMetaDataModel.fromJson(Map<String, dynamic> json) =>
      _$AppInfoMetaDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$AppInfoMetaDataModelToJson(this);
}
@JsonSerializable()
class OfferModel{
  String ? id;
  Name? key;
  Name? description;
  String? link;
  String? type;
  bool? isInternal;
  OfferModel({this.description,this.link,this.type,this.isInternal,this.id,this.key});
  factory OfferModel.fromJson(Map<String, dynamic> json) => _$OfferModelFromJson(json);
  Map<String, dynamic> toJson() => _$OfferModelToJson(this);
}
