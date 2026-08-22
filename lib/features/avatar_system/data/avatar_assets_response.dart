import 'package:json_annotation/json_annotation.dart';
part 'avatar_assets_response.g.dart';

@JsonSerializable()
class AvatarAssetsModel {
  List<AvatarAssetsComponent>? hairList;
  List<AvatarAssetsComponent>? faceList;
  List<AvatarAssetsComponent>? accessoriesList;
  List<AvatarAssetsComponent>? skinList;
  List<AvatarAssetsComponent>? eyesList;
  List<AvatarAssetsComponent>? clothList;
  AvatarAssetsModel({this.hairList, this.faceList, this.accessoriesList, this.skinList, this.eyesList, this.clothList});

  factory AvatarAssetsModel.fromJson(Map<String, dynamic> json) => _$AvatarAssetsModelFromJson(json);

  Map<String, dynamic> toJson() => _$AvatarAssetsModelToJson(this);
}

@JsonSerializable()
class AvatarAssetsComponent {
  String? id;
  String? avatarPath;
//  String? avatarCode;
  AvatarAssetsComponent({this.id, this.avatarPath,/* this.avatarCode*/});
  factory AvatarAssetsComponent.fromJson(Map<String, dynamic> json) => _$AvatarAssetsComponentFromJson(json);
  Map<String, dynamic> toJson() => _$AvatarAssetsComponentToJson(this);
}
