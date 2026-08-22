
import 'package:el_moasser_app/core/models/empty_response_model.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/subject_list_response.dart';

class SubjectRepo extends BaseRepository {
  final ApiService _apiService;

  SubjectRepo(this._apiService);


  Future<ApiResult<List<SubjectModel>>> getSubjectList({int? termKey}) async {
    return await safeApiCall(() => _apiService.getSubjectList(termKey));
  }

  Future<ApiResult<List<SubjectModel>>> filterSubjects({
    String? termId,
    String? trackId,
    String? gradeId,
    String? name,
  }) async {
    return await safeApiCall(() => _apiService.filterSubjects(
          termId,
          trackId,
          gradeId,
          name,
        ));
  }


  /// [gradeId] is null for accounts that aren't tied to a single grade (teachers),
  /// in which case the key is left out of the body entirely rather than sent empty.
  Future<ApiResult<EmptyResponse>> addScannedSubject({required String barcode,required int forceAdd,String? gradeId}) async {
    return await safeApiCall(() => _apiService.addScannedSubject({
      'barcodeValue':barcode,
      'ForceScan':forceAdd,
      'gradeId': ?gradeId,

    }));
  }




}
