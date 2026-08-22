
import 'package:dio/dio.dart' as dio;
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../model/channel_response.dart';

class ChannelRepo extends BaseRepository {
  final ApiService _apiService;

  ChannelRepo(this._apiService);

  /// Fetches the full [LearningObjectModel] for a learning object by id.
  /// Used before navigation so the player gets complete data (chapters, seek
  /// settings, resume position) that the channel message payload omits.
  Future<ApiResult<LearningObjectModel>> getLoData(String id) {
    return safeApiCall(() => _apiService.getLoData(id));
  }

  Future<ApiResult<ChannelResponse>> getChannelMessages({
    required String channelId,
    required int pageNumber,
    required int pageSize,
    //required String learningObjectId,
    bool useMock = false,
  }) async {
    if (useMock) {
      await Future.delayed(const Duration(seconds: 1));
      return _getMockData();
    }
    return await safeApiCall(() => _apiService.getChannelMessages(channelId,pageNumber,pageSize));
  }

  Future<ApiResult<List<MessageModel>>> sendChannelMessages({
    required Map<String, dynamic> json,
    XFile? file,
    required List<String> channelId,
  }) async {
    try {
      final formData = dio.FormData();

      // channelIds
      for (final id in channelId) {
        formData.fields.add(
          MapEntry('channelIds', id),
        );
      }

      // text
      if (json['text'] != null) {
        formData.fields.add(
          MapEntry('text', json['text'].toString()),
        );
      }

      // learningObjectId
      if (json['learningObjectId'] != null) {
        formData.fields.add(
          MapEntry(
            'learningObjectId',
            json['learningObjectId'].toString(),
          ),
        );
      }

      // attachment
      if (file != null) {
        final fileExtension = extension(file.path).toLowerCase();

        MediaType contentType;

        switch (fileExtension) {
          case '.svg':
            contentType = MediaType('image', 'svg+xml');
            break;
          case '.png':
            contentType = MediaType('image', 'png');
            break;
          case '.jpg':
          case '.jpeg':
            contentType = MediaType('image', 'jpeg');
            break;
          case '.gif':
            contentType = MediaType('image', 'gif');
            break;
          case '.webp':
            contentType = MediaType('image', 'webp');
            break;
          case '.pdf':
            contentType = MediaType('application', 'pdf');
            break;
          default:
            contentType = MediaType('application', 'octet-stream');
        }

        final multipartFile = await dio.MultipartFile.fromFile(
          file.path,
          filename: basename(file.path),
          contentType: contentType,
        );

        formData.files.add(
          MapEntry('attachment', multipartFile),
        );
      }

      return safeApiCall(
            () => _apiService.sendChannelMessages(formData),
      );
    } catch (e) {
      return ApiResult.failure(
        DataSource.unknown.getResponse(),
      );
   }
  }

  ApiResult<ChannelResponse> _getMockData(){
    final mockJson = {
      "items": [
        {
          "id": "3794576d-7c9d-4467-ba76-1c260f3ffc9c",
          "channelId": "ee93de82-8810-46f9-b914-b7dc8edd006e",
          "text": "ذاكروا ال pdf",
          "attachmentUrl": "https://storage.gps.com.eg/channel-messages/b89cce4e-506d-49e9-bcc3-b8bdc7679e62.webp",
          "learningObjectId": null,
          "createdAt": "2026-06-21T09:15:26.8949347",
          "totalSeenCount": 0,
          "totalReactionsCount": 0,
          "myReaction": null
        },
        {
          "id": "e5b98e90-1d8c-47a7-977f-820a63493cdd",
          "channelId": "ee93de82-8810-46f9-b914-b7dc8edd006e",
          "text": "لازم تسمعوا الفيديو دا يا شباب قبل الدرس الجاي",
          "attachmentUrl": null,
          "learningObjectId": null,
          "createdAt": "2026-06-21T09:08:15.374216",
          "totalSeenCount": 0,
          "totalReactionsCount": 0,
          "myReaction": null
        },
        {
          "id": "dd151e59-676a-41be-a354-b5f519cdafbd",
          "channelId": "ee93de82-8810-46f9-b914-b7dc8edd006e",
          "text": "asdf",
          "attachmentUrl": null,
          "learningObjectId": null,
          "createdAt": "2026-06-21T08:48:26.6445262",
          "totalSeenCount": 0,
          "totalReactionsCount": 0,
          "myReaction": null
        }
      ],
      "page": 1,
      "pageSize": 15,
      "totalCount": 3,
      "hasNextPage": false,
      "hasPreviousPage": false,
      "totalPages": 1
    };
    return ApiResult.success(
      data: ChannelResponse.fromJson(mockJson),
    );
  }

  Future<ApiResult<dynamic>> addMessageReaction(String channelId, String messageId) async {
    final result = await safeApiCall(() => _apiService.addMessageReaction(channelId, messageId));
    return result.when(
      success: (data) => ApiResult.success(data: data),
      failure: (error) => ApiResult.failure(error),
    );
  }
}
