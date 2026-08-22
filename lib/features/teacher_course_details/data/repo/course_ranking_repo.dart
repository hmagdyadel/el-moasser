import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/course_ranking_model.dart';

class CourseRankingRepo extends BaseRepository {
  // ignore: unused_field
  final ApiService _apiService;

  CourseRankingRepo(this._apiService);

  Future<ApiResult<CourseRankingResponse>> getCourseRanking({
    required String courseId,
    required String period,
    bool useMock = false,
    bool isStudent = false,
  }) async {
    if (useMock) {
      await Future.delayed(const Duration(seconds: 1));
      return _getMockCourseRanking(period);
    }

    final result = await safeApiCall(() => isStudent 
      ? _apiService.getStudentCourseRanking(courseId, period)
      : _apiService.getCourseRanking(courseId, period)
    );
    return result.when(
      success: (data) => ApiResult.success(data: data ?? CourseRankingResponse()),
      failure: (error) => ApiResult.failure(error),
    );
  }

  ApiResult<CourseRankingResponse> _getMockCourseRanking(String period) {
    final mockJson = {
      "value": _buildMockRankingData(period),
      "isSuccess": true,
      "status": 200,
    };

    return ApiResult.success(
      data: CourseRankingResponse.fromJson(mockJson['value'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> _buildMockRankingData(String period) {
    if (period == "week") {
      return _getWeekMockData();
    } else if (period == "month") {
      return _getMonthMockData();
    } else {
      return _getDurationMockData();
    }
  }

  Map<String, dynamic> _getWeekMockData() {
    return {
      "students": [
        {
          "rank": 1,
          "id": "usr_001",
          "name": "هيثم أحمد",
          "profile_image": null,
          "gender": "male",
          "score": 290,
          "total_score": 300
        },
        {
          "rank": 2,
          "id": "usr_002",
          "name": "ياسمين خالد",
          "profile_image": null,
          "gender": "female",
          "score": 285,
          "total_score": 300
        },
        {
          "rank": 3,
          "id": "usr_003",
          "name": "سارة عبدالله",
          "profile_image": null,
          "gender": "female",
          "score": 280,
          "total_score": 300
        },
        {
          "rank": 4,
          "id": "usr_004",
          "name": "مولر مجدي",
          "profile_image": null,
          "gender": "male",
          "score": 255,
          "total_score": 300
        },
        {
          "rank": 5,
          "id": "usr_005",
          "name": "عمر محمود",
          "profile_image": null,
          "gender": "male",
          "score": 250,
          "total_score": 300
        },
        {
          "rank": 6,
          "id": "usr_006",
          "name": "محمد حسن",
          "profile_image": null,
          "gender": "male",
          "score": 245,
          "total_score": 300
        },
        {
          "rank": 7,
          "id": "usr_007",
          "name": "نورا السيد",
          "profile_image": null,
          "gender": "female",
          "score": 240,
          "total_score": 300
        },
        {
          "rank": 8,
          "id": "usr_008",
          "name": "أحمد علي",
          "profile_image": null,
          "gender": "male",
          "score": 235,
          "total_score": 300
        },
        {
          "rank": 9,
          "id": "usr_009",
          "name": "فاطمة حسين",
          "profile_image": null,
          "gender": "female",
          "score": 230,
          "total_score": 300
        },
        {
          "rank": 10,
          "id": "usr_010",
          "name": "يوسف إبراهيم",
          "profile_image": null,
          "gender": "male",
          "score": 225,
          "total_score": 300
        },
        {
          "rank": 11,
          "id": "usr_011",
          "name": "مريم سعيد",
          "profile_image": null,
          "gender": "female",
          "score": 220,
          "total_score": 300
        },
        {
          "rank": 12,
          "id": "usr_012",
          "name": "علي رضا",
          "profile_image": null,
          "gender": "male",
          "score": 215,
          "total_score": 300
        },
        {
          "rank": 13,
          "id": "usr_013",
          "name": "دينا طارق",
          "profile_image": null,
          "gender": "female",
          "score": 210,
          "total_score": 300
        },
        {
          "rank": 14,
          "id": "usr_014",
          "name": "حسام مجدي",
          "profile_image": null,
          "gender": "male",
          "score": 205,
          "total_score": 300
        },
        {
          "rank": 15,
          "id": "usr_015",
          "name": "كريم وائل",
          "profile_image": null,
          "gender": "male",
          "score": 200,
          "total_score": 300
        },
        {
          "rank": 16,
          "id": "usr_016",
          "name": "ليلى محمد",
          "profile_image": null,
          "gender": "female",
          "score": 195,
          "total_score": 300
        },
        {
          "rank": 17,
          "id": "usr_017",
          "name": "تامر إسماعيل",
          "profile_image": null,
          "gender": "male",
          "score": 190,
          "total_score": 300
        },
        {
          "rank": 18,
          "id": "usr_018",
          "name": "هدى عادل",
          "profile_image": null,
          "gender": "female",
          "score": 185,
          "total_score": 300
        },
        {
          "rank": 19,
          "id": "usr_019",
          "name": "رانيا فؤاد",
          "profile_image": null,
          "gender": "female",
          "score": 180,
          "total_score": 300
        },
        {
          "rank": 20,
          "id": "usr_020",
          "name": "خالد سامي",
          "profile_image": null,
          "gender": "male",
          "score": 175,
          "total_score": 300
        }
      ],
      "current_user_rank": {
        "rank": 4,
        "id": "usr_004",
        "name": "مولر مجدي",
        "profile_image": null,
        "gender": "male",
        "score": 255,
        "total_score": 300
      }
    };
  }

  Map<String, dynamic> _getMonthMockData() {
    return {
      "students": [
        {
          "rank": 1,
          "id": "usr_001",
          "name": "هيثم أحمد",
          "profile_image": null,
          "gender": "male",
          "score": 1160,
          "total_score": 1200
        },
        {
          "rank": 2,
          "id": "usr_002",
          "name": "ياسمين خالد",
          "profile_image": null,
          "gender": "female",
          "score": 1140,
          "total_score": 1200
        },
        {
          "rank": 3,
          "id": "usr_003",
          "name": "سارة عبدالله",
          "profile_image": null,
          "gender": "female",
          "score": 1120,
          "total_score": 1200
        },
        {
          "rank": 4,
          "id": "usr_004",
          "name": "مولر مجدي",
          "profile_image": null,
          "gender": "male",
          "score": 1020,
          "total_score": 1200
        },
        {
          "rank": 5,
          "id": "usr_005",
          "name": "عمر محمود",
          "profile_image": null,
          "gender": "male",
          "score": 1000,
          "total_score": 1200
        },
        {
          "rank": 6,
          "id": "usr_006",
          "name": "محمد حسن",
          "profile_image": null,
          "gender": "male",
          "score": 980,
          "total_score": 1200
        },
        {
          "rank": 7,
          "id": "usr_007",
          "name": "نورا السيد",
          "profile_image": null,
          "gender": "female",
          "score": 960,
          "total_score": 1200
        },
        {
          "rank": 8,
          "id": "usr_008",
          "name": "أحمد علي",
          "profile_image": null,
          "gender": "male",
          "score": 940,
          "total_score": 1200
        },
        {
          "rank": 9,
          "id": "usr_009",
          "name": "فاطمة حسين",
          "profile_image": null,
          "gender": "female",
          "score": 920,
          "total_score": 1200
        },
        {
          "rank": 10,
          "id": "usr_010",
          "name": "يوسف إبراهيم",
          "profile_image": null,
          "gender": "male",
          "score": 900,
          "total_score": 1200
        },
        {
          "rank": 11,
          "id": "usr_011",
          "name": "مريم سعيد",
          "profile_image": null,
          "gender": "female",
          "score": 880,
          "total_score": 1200
        },
        {
          "rank": 12,
          "id": "usr_012",
          "name": "علي رضا",
          "profile_image": null,
          "gender": "male",
          "score": 860,
          "total_score": 1200
        },
        {
          "rank": 13,
          "id": "usr_013",
          "name": "دينا طارق",
          "profile_image": null,
          "gender": "female",
          "score": 840,
          "total_score": 1200
        },
        {
          "rank": 14,
          "id": "usr_014",
          "name": "حسام مجدي",
          "profile_image": null,
          "gender": "male",
          "score": 820,
          "total_score": 1200
        },
        {
          "rank": 15,
          "id": "usr_015",
          "name": "كريم وائل",
          "profile_image": null,
          "gender": "male",
          "score": 800,
          "total_score": 1200
        },
        {
          "rank": 16,
          "id": "usr_016",
          "name": "ليلى محمد",
          "profile_image": null,
          "gender": "female",
          "score": 780,
          "total_score": 1200
        },
        {
          "rank": 17,
          "id": "usr_017",
          "name": "تامر إسماعيل",
          "profile_image": null,
          "gender": "male",
          "score": 760,
          "total_score": 1200
        },
        {
          "rank": 18,
          "id": "usr_018",
          "name": "هدى عادل",
          "profile_image": null,
          "gender": "female",
          "score": 740,
          "total_score": 1200
        },
        {
          "rank": 19,
          "id": "usr_019",
          "name": "رانيا فؤاد",
          "profile_image": null,
          "gender": "female",
          "score": 720,
          "total_score": 1200
        },
        {
          "rank": 20,
          "id": "usr_020",
          "name": "خالد سامي",
          "profile_image": null,
          "gender": "male",
          "score": 700,
          "total_score": 1200
        }
      ],
      "current_user_rank": {
        "rank": 4,
        "id": "usr_004",
        "name": "مولر مجدي",
        "profile_image": null,
        "gender": "male",
        "score": 1020,
        "total_score": 1200
      }
    };
  }

  Map<String, dynamic> _getDurationMockData() {
    return {
      "students": [
        {
          "rank": 1,
          "id": "usr_001",
          "name": "هيثم أحمد",
          "profile_image": null,
          "gender": "male",
          "score": 3480,
          "total_score": 3600
        },
        {
          "rank": 2,
          "id": "usr_002",
          "name": "ياسمين خالد",
          "profile_image": null,
          "gender": "female",
          "score": 3420,
          "total_score": 3600
        },
        {
          "rank": 3,
          "id": "usr_003",
          "name": "سارة عبدالله",
          "profile_image": null,
          "gender": "female",
          "score": 3360,
          "total_score": 3600
        },
        {
          "rank": 4,
          "id": "usr_004",
          "name": "مولر مجدي",
          "profile_image": null,
          "gender": "male",
          "score": 3060,
          "total_score": 3600
        },
        {
          "rank": 5,
          "id": "usr_005",
          "name": "عمر محمود",
          "profile_image": null,
          "gender": "male",
          "score": 3000,
          "total_score": 3600
        },
        {
          "rank": 6,
          "id": "usr_006",
          "name": "محمد حسن",
          "profile_image": null,
          "gender": "male",
          "score": 2940,
          "total_score": 3600
        },
        {
          "rank": 7,
          "id": "usr_007",
          "name": "نورا السيد",
          "profile_image": null,
          "gender": "female",
          "score": 2880,
          "total_score": 3600
        },
        {
          "rank": 8,
          "id": "usr_008",
          "name": "أحمد علي",
          "profile_image": null,
          "gender": "male",
          "score": 2820,
          "total_score": 3600
        },
        {
          "rank": 9,
          "id": "usr_009",
          "name": "فاطمة حسين",
          "profile_image": null,
          "gender": "female",
          "score": 2760,
          "total_score": 3600
        },
        {
          "rank": 10,
          "id": "usr_010",
          "name": "يوسف إبراهيم",
          "profile_image": null,
          "gender": "male",
          "score": 2700,
          "total_score": 3600
        },
        {
          "rank": 11,
          "id": "usr_011",
          "name": "مريم سعيد",
          "profile_image": null,
          "gender": "female",
          "score": 2640,
          "total_score": 3600
        },
        {
          "rank": 12,
          "id": "usr_012",
          "name": "علي رضا",
          "profile_image": null,
          "gender": "male",
          "score": 2580,
          "total_score": 3600
        },
        {
          "rank": 13,
          "id": "usr_013",
          "name": "دينا طارق",
          "profile_image": null,
          "gender": "female",
          "score": 2520,
          "total_score": 3600
        },
        {
          "rank": 14,
          "id": "usr_014",
          "name": "حسام مجدي",
          "profile_image": null,
          "gender": "male",
          "score": 2460,
          "total_score": 3600
        },
        {
          "rank": 15,
          "id": "usr_015",
          "name": "كريم وائل",
          "profile_image": null,
          "gender": "male",
          "score": 2400,
          "total_score": 3600
        },
        {
          "rank": 16,
          "id": "usr_016",
          "name": "ليلى محمد",
          "profile_image": null,
          "gender": "female",
          "score": 2340,
          "total_score": 3600
        },
        {
          "rank": 17,
          "id": "usr_017",
          "name": "تامر إسماعيل",
          "profile_image": null,
          "gender": "male",
          "score": 2280,
          "total_score": 3600
        },
        {
          "rank": 18,
          "id": "usr_018",
          "name": "هدى عادل",
          "profile_image": null,
          "gender": "female",
          "score": 2220,
          "total_score": 3600
        },
        {
          "rank": 19,
          "id": "usr_019",
          "name": "رانيا فؤاد",
          "profile_image": null,
          "gender": "female",
          "score": 2160,
          "total_score": 3600
        },
        {
          "rank": 20,
          "id": "usr_020",
          "name": "خالد سامي",
          "profile_image": null,
          "gender": "male",
          "score": 2100,
          "total_score": 3600
        }
      ],
      "current_user_rank": {
        "rank": 4,
        "id": "usr_004",
        "name": "مولر مجدي",
        "profile_image": null,
        "gender": "male",
        "score": 3060,
        "total_score": 3600
      }
    };
  }
}
