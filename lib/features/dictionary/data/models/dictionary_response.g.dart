// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dictionary_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DictionaryDataModel _$DictionaryDataModelFromJson(Map<String, dynamic> json) =>
    DictionaryDataModel(
        sectionName: json['section_name'] as String?,
        sectionDrawType: json['section_draw_type'] as String?,
        assignedWordsList: (json['assigned_words'] as List<dynamic>?)
            ?.map((e) => AssignedWordsModel.fromJson(e as Map<String, dynamic>))
            .toList(),
        listening: json['listening'] == null
            ? null
            : ListeningModel.fromJson(
                json['listening'] as Map<String, dynamic>,
              ),
      )
      ..uid = (json['uid'] as num?)?.toInt()
      ..gridDataList = (json['grid_data'] as List<dynamic>?)
          ?.map((e) => GridDataModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$DictionaryDataModelToJson(
  DictionaryDataModel instance,
) => <String, dynamic>{
  'uid': instance.uid,
  'section_name': instance.sectionName,
  'section_draw_type': instance.sectionDrawType,
  'assigned_words': instance.assignedWordsList,
  'grid_data': instance.gridDataList,
  'listening': instance.listening,
};

ListeningModel _$ListeningModelFromJson(Map<String, dynamic> json) =>
    ListeningModel(
      heading: json['heading'] as String?,
      description: json['description'] as String?,
      soundPath: json['sound_path'] as String?,
      fileSrtPath: json['file_srt_path'] as String?,
    );

Map<String, dynamic> _$ListeningModelToJson(ListeningModel instance) =>
    <String, dynamic>{
      'heading': instance.heading,
      'description': instance.description,
      'sound_path': instance.soundPath,
      'file_srt_path': instance.fileSrtPath,
    };

AssignedWordsModel _$AssignedWordsModelFromJson(Map<String, dynamic> json) =>
    AssignedWordsModel(
      name: json['name'] as String?,
      wordType: json['word_type'] as String?,
      wordSoundPath: json['word_sound_path'] as String?,
      imagePath: json['image_path'] as String?,
      translatedWords: (json['translated_words'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      soundLoading: json['soundLoading'] as bool?,
      isPlaying: json['isPlaying'] as bool?,
    );

Map<String, dynamic> _$AssignedWordsModelToJson(AssignedWordsModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'word_type': instance.wordType,
      'word_sound_path': instance.wordSoundPath,
      'image_path': instance.imagePath,
      'translated_words': instance.translatedWords,
      'soundLoading': instance.soundLoading,
      'isPlaying': instance.isPlaying,
    };

GridDataModel _$GridDataModelFromJson(Map<String, dynamic> json) =>
    GridDataModel(
      uid: (json['uid'] as num?)?.toInt(),
      flagImage: (json['flag_image'] as num?)?.toInt(),
      firstWord: json['first_word'] == null
          ? null
          : GridWordModel.fromJson(json['first_word'] as Map<String, dynamic>),
      secondWord: json['second_word'] == null
          ? null
          : GridWordModel.fromJson(json['second_word'] as Map<String, dynamic>),
      active: (json['active'] as num?)?.toInt(),
    );

Map<String, dynamic> _$GridDataModelToJson(GridDataModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'flag_image': instance.flagImage,
      'first_word': instance.firstWord,
      'second_word': instance.secondWord,
      'active': instance.active,
    };

GridWordModel _$GridWordModelFromJson(Map<String, dynamic> json) =>
    GridWordModel(
      uid: (json['uid'] as num?)?.toInt(),
      name: json['name'] as String?,
      flagImage: (json['flag_image'] as num?)?.toInt(),
      flagWordType: (json['flag_word_type'] as num?)?.toInt(),
      tableSource: json['table_source'] as String?,
      tableId: (json['table_id'] as num?)?.toInt(),
      translations: (json['translations'] as List<dynamic>?)
          ?.map((e) => GridTranslationModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$GridWordModelToJson(GridWordModel instance) =>
    <String, dynamic>{
      'uid': instance.uid,
      'name': instance.name,
      'flag_image': instance.flagImage,
      'flag_word_type': instance.flagWordType,
      'table_source': instance.tableSource,
      'table_id': instance.tableId,
      'translations': instance.translations,
    };

GridTranslationModel _$GridTranslationModelFromJson(
  Map<String, dynamic> json,
) => GridTranslationModel(
  uid: (json['uid'] as num?)?.toInt(),
  translation: json['translation'] as String?,
);

Map<String, dynamic> _$GridTranslationModelToJson(
  GridTranslationModel instance,
) => <String, dynamic>{
  'uid': instance.uid,
  'translation': instance.translation,
};
