import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/networking/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../../login/data/models/login_response.dart';
import '../model/complete_account_model.dart';

class CompleteAccountRepo extends BaseRepository {
  final ApiService _apiService;

  CompleteAccountRepo(this._apiService);

  Future<ApiResult<UserDataModel>> completeAccount(
      CompleteAccountModel completeAccountModel,
      File? avatarFile,
      ) async {
    try{
      // Create FormData from the model
      FormData formData = FormData.fromMap(completeAccountModel.toJson());

      debugPrint("is avatar null ${avatarFile!=null}");

      // Add the avatar file if it exists
      if (avatarFile != null) {
        // Get the file extension to determine content type
        debugPrint("we will send image with request");
        final fileExtension = extension(avatarFile.path).toLowerCase();
        MediaType contentType;

        // Determine the content type based on file extension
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
          default:
            contentType = MediaType('image', 'jpeg');
        }
        MultipartFile avatarMultipartFile = await MultipartFile.fromFile(
          avatarFile.path,
          filename: basename(avatarFile.path),
          contentType: contentType,

        );
        formData.files.add(
          MapEntry(
            'avatarFile',
            avatarMultipartFile,
          ),
        );
      }
        final childId = UserUtilities().activeChildForParent?.id;
        if (childId != null) {
          debugPrint("""
✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅
✅      Sending request for child $childId with name ${UserUtilities().activeChildForParent?.fullName}      ✅
✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅✅
                                        """);


        }




      return safeApiCall(() => _apiService.completeAccount(formData,childId,),
      );
    }catch(e){
      return ApiResult.failure(DataSource.unknown.getResponse());
    }
  }
}