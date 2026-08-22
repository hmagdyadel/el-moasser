
import 'package:el_moasser_app/features/study_plan/data/study_plan_model.dart';

import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../../../core/constants/app_enums.dart';

class StudyPlanRepo extends BaseRepository {
  final ApiService _apiService;

  StudyPlanRepo(this._apiService);



  Future<ApiResult<StudyPlanModel>> getStudyPlan({required String subjectId, bool useMock=false}) async {
    if(useMock)
      {
       // await Future.delayed(const Duration(seconds: 3));
        return _getMockData();
      }
    return await safeApiCall(() => _apiService.getStudyPlan(subjectId));
  }

  ApiResult<StudyPlanModel>_getMockData(){
    final mockJson = {
      "value": {
        "id": "b395d725-92b4-47ca-a9c3-0059384ec643",
        "name": "Sample Study Plan 2026",
        "subject": {
          "id": "804f8cff-d38f-4edb-adf5-70ac389d5fca",
          "name": "الفيزياء",
          "colorCode": "#E8F0FF",
          "secondColorCode": "#006FB6",
          "iconPath": "https://storage.gps.com.eg/assets/1770025056fa04fa52-a2e5-476d-ae95-6b4832167f66.webp"
        },
        "months": [
          // ===================== يناير (تنويع كامل) =====================
          {
            "monthName": "يناير",
            "monthCode": "1",
            "weeksList": [
              {
                "weekName": "الأسبوع \n 1",
                "isCurrentWeek": false,
                "hasLos": true,
                "isCompleted": true,
                "labelsList": [
                  {
                    "labelName": "النحو",
                    "losList": [
                      {
                        "id": "los_001",
                        "name": "اللام الشمسية والقمرية",
                        "thumbnail": "https://cdn-icons-png.flaticon.com/512/3900/3900172.png",
                        "mediaFile": null,
                        "orientation": 0,
                        "minDegree": 0,
                        "maxDegree": 5,
                        "rewardPoints": 10,
                        "duration": 12,
                        "type": {
                          "id": "type_lesson",
                          "name": "درس",
                          "icon": "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                        },
                        "subType": {
                          "id": "sub_video",
                          "name": "فيديو",
                          "icon": "https://cdn-icons-png.flaticon.com/512/727/727245.png",
                          "loTypeId": "type_lesson"
                        },
                        "accessLevel": AccessLevelEnum.subscribed.value,
                        "pageNumber": 1,
                        "arrange": 1,
                        "isComplete": true,
                        "isBookmarked": true,
                        "userDegree": 5
                      },
                      {
                        "id": "los_002",
                        "name": "تدريبات على اللام",
                        "thumbnail": "https://cdn-icons-png.flaticon.com/512/10339/10339556.png",
                        "mediaFile": null,
                        "orientation": 0,
                        "minDegree": 0,
                        "maxDegree": 5,
                        "rewardPoints": 8,
                        "duration": 8,
                        "type": {
                          "id": "type_exam",
                          "name": "تقييم",
                          "icon": "https://cdn-icons-png.flaticon.com/512/2921/2921222.png"
                        },
                        "subType": {
                          "id": "sub_quiz",
                          "name": "اختبار",
                          "icon": "https://cdn-icons-png.flaticon.com/512/2921/2921222.png",
                          "loTypeId": "type_exam"
                        },
                        "accessLevel": AccessLevelEnum.subscribed.value,
                        "pageNumber": 2,
                        "arrange": 2,
                        "isComplete": true,
                        "isBookmarked": false,
                        "userDegree": 4
                      }
                    ]
                  },
                  {
                    "labelName": "الإملاء",
                    "losList": [
                      {
                        "id": "los_003",
                        "name": "الهمزة المتوسطة",
                        "thumbnail": "https://cdn-icons-png.flaticon.com/512/5231/5231719.png",
                        "mediaFile": null,
                        "orientation": 0,
                        "minDegree": 0,
                        "maxDegree": 5,
                        "rewardPoints": 5,
                        "duration": 6,
                        "type": {
                          "id": "type_lesson",
                          "name": "درس",
                          "icon": "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                        },
                        "subType": {
                          "id": "sub_read",
                          "name": "قراءة",
                          "icon": "https://cdn-icons-png.flaticon.com/512/3064/3064197.png",
                          "loTypeId": "type_lesson"
                        },
                        "accessLevel": AccessLevelEnum.subscribed.value,
                        "pageNumber": 1,
                        "arrange": 1,
                        "isComplete": false,
                        "isBookmarked": true,
                        "userDegree": null
                      }
                    ]
                  }
                ]
              },
              {
                "weekName": "الأسبوع \n 2",
                "isCurrentWeek": true,
                "hasLos": true,
                "isCompleted": false,
                "labelsList": [
                  {
                    "labelName": "النصوص",
                    "losList": [
                      {
                        "id": "los_004",
                        "name": "قصيدة أحمد شوقي",
                        "thumbnail": "https://cdn-icons-png.flaticon.com/512/3900/3900172.png",
                        "mediaFile": null,
                        "orientation": 0,
                        "minDegree": 0,
                        "maxDegree": 10,
                        "rewardPoints": 12,
                        "duration": 15,
                        "type": {
                          "id": "type_lesson",
                          "name": "درس",
                          "icon": "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                        },
                        "subType": {
                          "id": "sub_video",
                          "name": "فيديو",
                          "icon": "https://cdn-icons-png.flaticon.com/512/727/727245.png",
                          "loTypeId": "type_lesson"
                        },
                        "accessLevel": AccessLevelEnum.subscribed.value,
                        "pageNumber": 1,
                        "arrange": 1,
                        "isComplete": false,
                        "isBookmarked": false,
                        "userDegree": 0
                      }
                    ]
                  }
                ]
              }
            ]
          },

          // ===================== فبراير (Labels بدون LOS) =====================
          {
            "monthName": "فبراير",
            "monthCode": "2",
            "weeksList": [
              {
                "weekName": "الأسبوع \n 1",
                "isCurrentWeek": false,
                "hasLos": false,
                "isCompleted": false,
                "labelsList": [
                  { "labelName": "الرياضيات", "losList": [] },
                  { "labelName": "العلوم", "losList": [] }
                ]
              }
            ]
          },

          // ===================== مارس (فاضي) =====================
          {
            "monthName": "مارس",
            "monthCode": "3",
            "weeksList": [
              {
                "weekName": "الأسبوع \n 1",
                "isCurrentWeek": false,
                "hasLos": false,
                "isCompleted": false,
                "labelsList": []
              }
            ]
          },

          // ===================== أبريل =====================
          {
            "monthName": "أبريل",
            "monthCode": "4",
            "weeksList": [
              {
                "weekName": "الأسبوع \n 1",
                "isCurrentWeek": false,
                "hasLos": true,
                "isCompleted": false,
                "labelsList": [
                  {
                    "labelName": "العلوم",
                    "losList": [
                      {
                        "id": "los_010",
                        "name": "الخلية الحية",
                        "thumbnail": "https://cdn-icons-png.flaticon.com/512/3900/3900172.png",
                        "mediaFile": null,
                        "orientation": 0,
                        "minDegree": 0,
                        "maxDegree": 10,
                        "rewardPoints": 10,
                        "duration": 18,
                        "type": {
                          "id": "type_lesson",
                          "name": "درس",
                          "icon": "https://cdn-icons-png.flaticon.com/512/3135/3135715.png"
                        },
                        "subType": {
                          "id": "sub_read",
                          "name": "قراءة",
                          "icon": "https://cdn-icons-png.flaticon.com/512/3064/3064197.png",
                          "loTypeId": "type_lesson"
                        },
                        "accessLevel": AccessLevelEnum.subscribed.value,
                        "pageNumber": 1,
                        "arrange": 1,
                        "isComplete": false,
                        "isBookmarked": true,
                        "userDegree": 0
                      }
                    ]
                  }
                ]
              }
            ]
          }
        ]
      },
      "isSuccess": true,
      "status": 200
    };





    return ApiResult.success(data: StudyPlanModel.fromJson(mockJson['value'] as Map<String, dynamic>,));

  }


}
