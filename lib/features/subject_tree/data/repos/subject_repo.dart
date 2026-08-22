
import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../models/subject_tree_response.dart';

class SubjectTreeRepo extends BaseRepository {
  final ApiService _apiService;

  SubjectTreeRepo(this._apiService);

  Future<ApiResult<List<SubjectsTreeData>>> getSubjectTree(String subjectId,{bool useMock=false}) async {
    if(useMock){
      return _getMockData();
    }
    return safeApiCall(() => _apiService.getSubjectTree(subjectId,));
  }

  Future<ApiResult<List<SubjectsTreeData>>> _getMockData() async {
    final mockJson = {
      "value": [
        {
          "uid": 1,
          "subject_info_id": 101,
          "tree_name": "الباب الأول-.-الفصل الأول -.-اسم الفصل بالكامل",
          "parent_id": null,
          "is_completed": false,
          "free": 0,
          "index": 0,
          "maxDegree": 20,
          "studentDegree": 12,
          "subject_info": {
            "subject_info_id": 101,
            "name": "Mathematics",
            "subscriber": true,
            "free": 0,
            "correction_feature": 1,
            "subject_style": {
              "image_path": "assets/images/math.png",
              "main_color": "#4CAF50"
            },
            "lang": {
              "name": "English",
              "symbol": "en"
            }
          },
          "childern": [
            {
              "uid": 2,
              "subject_info_id": 101,
              "tree_name": "Algebra",
              "parent_id": 1,
              "is_completed": true,
              "free": 1,
              "index": 0,
              "maxDegree": 20,
              "studentDegree": 12,
              "childern": []
            },
            {
              "uid": 2,
              "subject_info_id": 101,
              "tree_name": "Algebra",
              "parent_id": 1,
              "is_completed": true,
              "free": 1,
              "index": 0,
              "maxDegree": 20,
              "studentDegree": 12,
              "childern": []
            },
            {
              "uid": 3,
              "subject_info_id": 101,
              "tree_name": "Geometry",
              "parent_id": 1,
              "is_completed": true,
              "free": 0,
              "index": 1,
              "maxDegree": 20,
              "studentDegree": 12,
              "childern": []
            }
          ]
        },
        {
          "uid": 4,
          "subject_info_id": 102,
          "tree_name": "Physics",
          "parent_id": null,
          "is_completed": false,
          "free": 1,
          "index": 1,
          "maxDegree": 20,
          "studentDegree": 12,
          "subject_info": {
            "subject_info_id": 102,
            "name": "Physics",
            "subscriber": false,
            "free": 1,
            "correction_feature": 0,
            "subject_style": {
              "image_path": "assets/images/physics.png",
              "main_color": "#2196F3"
            },
            "lang": {
              "name": "Arabic",
              "symbol": "ar"
            }
          },
          "childern": []
        },

      ],
      "isSuccess": true,
      "status": 200
    };

    final List<SubjectsTreeData> list =
    (mockJson["value"] as List)
        .map((e) => SubjectsTreeData.fromJson(e))
        .toList();

    return ApiResult.success(data: list);
  }

}
