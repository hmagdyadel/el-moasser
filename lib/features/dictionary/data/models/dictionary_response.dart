import 'package:freezed_annotation/freezed_annotation.dart';

part 'dictionary_response.g.dart';

@JsonSerializable()
class DictionaryDataModel {
  int? uid;
  @JsonKey(name: "section_name")
  String? sectionName;

  @JsonKey(name: "section_draw_type")
  String? sectionDrawType;

  @JsonKey(name: "assigned_words")
  List<AssignedWordsModel>? assignedWordsList;

  @JsonKey(name: "grid_data")
  List<GridDataModel>? gridDataList;

  ListeningModel? listening;

  DictionaryDataModel({
    required this.sectionName,
    required this.sectionDrawType,
    required this.assignedWordsList,
    required this.listening
  });

  Map<String, dynamic> toJson() => _$DictionaryDataModelToJson(this);

  factory DictionaryDataModel.fromJson(Map<String, dynamic> json) =>
      _$DictionaryDataModelFromJson(json);
}

@JsonSerializable()
class ListeningModel {
  String? heading;
  String? description;

  @JsonKey(name: "sound_path")
  String? soundPath;
  @JsonKey(name: "file_srt_path")
  String? fileSrtPath;

  ListeningModel ({
    required this.heading,
    required this.description,
    required this.soundPath,
    required this.fileSrtPath,
  });
  factory ListeningModel.fromJson(Map<String, dynamic> json) =>
      _$ListeningModelFromJson(json);
  Map<String, dynamic> toJson() => _$ListeningModelToJson(this);
}

@JsonSerializable()
class AssignedWordsModel {
  String? name;

  @JsonKey(name: "word_type")
  String? wordType;

  @JsonKey(name: "word_sound_path")
  String? wordSoundPath;

  @JsonKey(name: "image_path")
  String? imagePath;

  @JsonKey(name: "translated_words")
  List<String>? translatedWords;
  bool? soundLoading = false;
  bool? isPlaying = false;

  AssignedWordsModel(
      {required this.name,
      required this.wordType,
      required this.wordSoundPath,
      required this.imagePath,
      required this.translatedWords,
      this.soundLoading,
      this.isPlaying});

  Map<String, dynamic> toJson() => _$AssignedWordsModelToJson(this);

  factory AssignedWordsModel.fromJson(Map<String, dynamic> json) =>
      _$AssignedWordsModelFromJson(json);
}


@JsonSerializable()
class GridDataModel {
  int? uid;

  @JsonKey(name: "flag_image")
  int? flagImage;

  @JsonKey(name: "first_word")
  GridWordModel? firstWord;

  @JsonKey(name: "second_word")
  GridWordModel? secondWord;

  int? active;

  GridDataModel({
    this.uid,
    this.flagImage,
    this.firstWord,
    this.secondWord,
    this.active,
  });

  factory GridDataModel.fromJson(Map<String, dynamic> json) =>
      _$GridDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$GridDataModelToJson(this);
}

@JsonSerializable()
class GridWordModel {
  int? uid;
  String? name;

  @JsonKey(name: "flag_image")
  int? flagImage;

  @JsonKey(name: "flag_word_type")
  int? flagWordType;

  @JsonKey(name: "table_source")
  String? tableSource;

  @JsonKey(name: "table_id")
  int? tableId;

  List<GridTranslationModel>? translations;

  GridWordModel({
    this.uid,
    this.name,
    this.flagImage,
    this.flagWordType,
    this.tableSource,
    this.tableId,
    this.translations,
  });

  factory GridWordModel.fromJson(Map<String, dynamic> json) =>
      _$GridWordModelFromJson(json);
  Map<String, dynamic> toJson() => _$GridWordModelToJson(this);
}

@JsonSerializable()
class GridTranslationModel {
  int? uid;
  String? translation;

  GridTranslationModel({this.uid, this.translation});

  factory GridTranslationModel.fromJson(Map<String, dynamic> json) =>
      _$GridTranslationModelFromJson(json);
  Map<String, dynamic> toJson() => _$GridTranslationModelToJson(this);
}