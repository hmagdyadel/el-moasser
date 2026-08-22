import '../../../../core/networking/api_result.dart';
import '../../../../core/networking/api_service.dart';
import '../../../../core/networking/safe_call.dart';
import '../model/homework_model.dart';
import '../../../teacher_courses/data/models/teacher_courses.dart';

import '../model/homework_list_response.dart';
import '../model/create_homework_request.dart';
import '../model/edit_homework_request.dart';
import '../model/homework_students_response.dart';

class HomeworkRepo extends BaseRepository {
  final ApiService _apiService;

  HomeworkRepo(this._apiService);

  // ─────────────────────────── Homework List ───────────────────────────

  Future<ApiResult<HomeworkListResponse>> getCourseAssignments({
    String? courseId,
    required int pageNumber,
    int pageSize = 20,
    bool isArchived = false,
    String? status,
    String? sortBy,
  }) async {
    final result = await safeApiCall(
      () => _apiService.getCourseAssignments(pageNumber, pageSize, courseId, isArchived, status, sortBy),
    );
    return result.when(
      success: (data) {
        return ApiResult.success(data: data ?? HomeworkListResponse(items: []));
      },
      failure: (error) => ApiResult.failure(error),
    );
  }

  Future<ApiResult<HomeworkStudentsResponse>> getHomeworkStudents({required String courseAssignmentId}) async {
    final result = await safeApiCall(
      () => _apiService.getHomeworkStudents(courseAssignmentId),
    );
    return result.when(
      success: (data) => ApiResult.success(data: data),
      failure: (error) => ApiResult.failure(error),
    );
  }

  // ApiResult<List<HomeworkItemModel>> _getMockHomeworkList() {
  //   final mockJson = {
  //     "value": [
  //       {
  //         "id": "hw_001",
  //         "name": "واجب الفصل الأول - نحو",
  //         "startDate": "2026-10-20T00:00:00.0000000",
  //         "endDate": "2026-10-22T00:00:00.0000000",
  //         "isSent": true,
  //         "totalStudents": 45,
  //         "solvedStudents": 12,
  //         "studentAvatars": [
  //           {
  //             "id": "sub_001",
  //             "fullName": "مولر مجدي",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           },
  //           {
  //             "id": "sub_002",
  //             "fullName": "هيثم أحمد",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           },
  //           {
  //             "id": "sub_003",
  //             "fullName": "ياسمين خالد",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           }
  //         ],
  //       },
  //       {
  //         "id": "hw_002",
  //         "name": "واجب القراءة - الأدب",
  //         "startDate": "2026-10-18T00:00:00.0000000",
  //         "endDate": "2026-10-20T00:00:00.0000000",
  //         "isSent": false,
  //         "totalStudents": 45,
  //         "solvedStudents": 0,
  //         "studentAvatars": [
  //           {
  //             "id": "sub_004",
  //             "fullName": "عمر محمود",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           },
  //           {
  //             "id": "sub_005",
  //             "fullName": "سارة عبدالله",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           },
  //           {
  //             "id": "sub_006",
  //             "fullName": "محمد حسن",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           }
  //         ],
  //       },
  //       {
  //         "id": "hw_003",
  //         "name": "تدريبات الهمزة المتوسطة",
  //         "startDate": "2026-10-15T00:00:00.0000000",
  //         "endDate": "2026-10-17T00:00:00.0000000",
  //         "isSent": true,
  //         "totalStudents": 40,
  //         "solvedStudents": 28,
  //         "studentAvatars": [
  //           {
  //             "id": "sub_007",
  //             "fullName": "أحمد علي",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           },
  //           {
  //             "id": "sub_008",
  //             "fullName": "فاطمة حسين",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           }
  //         ],
  //       },
  //       {
  //         "id": "hw_004",
  //         "name": "واجب البلاغة - التشبيه",
  //         "startDate": "2026-10-12T00:00:00.0000000",
  //         "endDate": "2026-10-14T00:00:00.0000000",
  //         "isSent": false,
  //         "totalStudents": 38,
  //         "solvedStudents": 0,
  //         "studentAvatars": [
  //           {
  //             "id": "sub_009",
  //             "fullName": "يوسف إبراهيم",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           }
  //         ],
  //       },
  //       {
  //         "id": "hw_005",
  //         "name": "واجب الإعراب والتحليل",
  //         "startDate": "2026-10-10T00:00:00.0000000",
  //         "endDate": "2026-10-12T00:00:00.0000000",
  //         "isSent": true,
  //         "totalStudents": 45,
  //         "solvedStudents": 40,
  //         "studentAvatars": [
  //           {
  //             "id": "sub_010",
  //             "fullName": "مريم سعيد",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           },
  //           {
  //             "id": "sub_011",
  //             "fullName": "علي رضا",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           },
  //           {
  //             "id": "sub_012",
  //             "fullName": "دينا طارق",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           }
  //         ],
  //       },
  //       {
  //         "id": "hw_006",
  //         "name": "مراجعة شاملة - النصوص",
  //         "startDate": "2026-10-08T00:00:00.0000000",
  //         "endDate": "2026-10-10T00:00:00.0000000",
  //         "isSent": true,
  //         "totalStudents": 42,
  //         "solvedStudents": 35,
  //         "studentAvatars": [
  //           {
  //             "id": "sub_013",
  //             "fullName": "حسام مجدي",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           },
  //           {
  //             "id": "sub_014",
  //             "fullName": "كريم وائل",
  //             "profileImage": "https://storage.gps.com.eg/assets/1777976909a4ff8bed-6bfd-40d4-8b1a-18e728065be7.webp"
  //           }
  //         ],
  //       },
  //     ],
  //     "isSuccess": true,
  //     "status": 200,
  //   };
  //
  //   final list = (mockJson['value'] as List<dynamic>)
  //       .map((e) => HomeworkItemModel.fromJson(e as Map<String, dynamic>))
  //       .toList();
  //
  //   return ApiResult.success(data: list);
  // }

  // ─────────────────────── Homework Details ────────────────────────

  Future<ApiResult<HomeworkDetailModel>> getHomeworkDetails({
    required String homeworkId,
    bool useMock = true,
  }) async {
    if (useMock) {
      await Future.delayed(const Duration(seconds: 1));
      return _getMockHomeworkDetails(homeworkId);
    }


    // return await safeApiCall(() => _apiService.getHomeworkDetails(homeworkId));
    return _getMockHomeworkDetails(homeworkId);
  }

  ApiResult<HomeworkDetailModel> _getMockHomeworkDetails(String homeworkId) {
    // Map each homework ID to its own detail data
    final allDetails = _buildAllMockDetails();
    final detailJson = allDetails[homeworkId] ?? allDetails.values.first;

    final mockJson = {"value": detailJson, "isSuccess": true, "status": 200};

    return ApiResult.success(
      data: HomeworkDetailModel.fromJson(
        mockJson['value'] as Map<String, dynamic>,
      ),
    );
  }

  Map<String, Map<String, dynamic>> _buildAllMockDetails() {
    return {
      "hw_001": {
        "id": "hw_001",
        "name": "واجب الفصل الأول - نحو",
        "subjectName": "اللغة العربية",
        "gradeName": "الصف الرابع الابتدائي",
        "startDate": "2026-10-20T00:00:00.0000000",
        "endDate": "2026-10-22T00:00:00.0000000",
        "status": "sent",
        "progress": 0.27,
        "totalStudents": 45,
        "image":
            "https://storage.gps.com.eg/assets/1770025056fa04fa52-a2e5-476d-ae95-6b4832167f66.webp",
        "courses": [
          {
            "id": "course_001",
            "name": "كورس النحو",
            "students": [
              {
                "studentName": "مولر مجدي",
                "studentImage": "",
                "interactedAt": "2026-10-20T08:15:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "هيثم أحمد",
                "studentImage": "",
                "interactedAt": "2026-10-20T09:30:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "ياسمين خالد",
                "studentImage": "",
                "interactedAt": "2026-10-20T10:00:00.0000000",
                "type": "read",
              },
              {
                "studentName": "عمر محمود",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "سارة عبدالله",
                "studentImage": "",
                "interactedAt": "2026-10-20T11:45:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "محمد حسن",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
          {
            "id": "course_002",
            "name": "كورس الإملاء",
            "students": [
              {
                "studentName": "أحمد علي",
                "studentImage": "",
                "interactedAt": "2026-10-20T08:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "فاطمة حسين",
                "studentImage": "",
                "interactedAt": "2026-10-20T12:00:00.0000000",
                "type": "read",
              },
              {
                "studentName": "يوسف إبراهيم",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "نورا السيد",
                "studentImage": "",
                "interactedAt": "2026-10-21T09:20:00.0000000",
                "type": "solved",
              },
            ],
          },
          {
            "id": "course_003",
            "name": "كورس النصوص",
            "students": [
              {
                "studentName": "كريم وائل",
                "studentImage": "",
                "interactedAt": "2026-10-21T14:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "مريم سعيد",
                "studentImage": "",
                "interactedAt": "2026-10-21T14:30:00.0000000",
                "type": "read",
              },
              {
                "studentName": "علي رضا",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "دينا طارق",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "حسام مجدي",
                "studentImage": "",
                "interactedAt": "2026-10-22T08:00:00.0000000",
                "type": "solved",
              },
            ],
          },
        ],
      },
      "hw_002": {
        "id": "hw_002",
        "name": "واجب القراءة - الأدب",
        "subjectName": "اللغة العربية",
        "gradeName": "الصف الرابع الابتدائي",
        "startDate": "2026-10-18T00:00:00.0000000",
        "endDate": "2026-10-20T00:00:00.0000000",
        "status": "ready_to_send",
        "progress": 0.0,
        "totalStudents": 45,
        "image":
            "https://storage.gps.com.eg/assets/1770025056fa04fa52-a2e5-476d-ae95-6b4832167f66.webp",
        "courses": [
          {
            "id": "course_004",
            "name": "كورس القراءة",
            "students": [
              {
                "studentName": "عبدالرحمن خالد",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "ليلى محمد",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "تامر إسماعيل",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "هدى عادل",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
          {
            "id": "course_005",
            "name": "كورس الأدب",
            "students": [
              {
                "studentName": "رانيا فؤاد",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "خالد سامي",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "ندى حسن",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
          {
            "id": "course_006",
            "name": "كورس التعبير",
            "students": [
              {
                "studentName": "سامح وجيه",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "ملك أشرف",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "باسم جمال",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "آية صلاح",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "إسلام عيد",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
        ],
      },
      "hw_003": {
        "id": "hw_003",
        "name": "تدريبات الهمزة المتوسطة",
        "subjectName": "اللغة العربية",
        "gradeName": "الصف الرابع الابتدائي",
        "startDate": "2026-10-15T00:00:00.0000000",
        "endDate": "2026-10-17T00:00:00.0000000",
        "status": "sent",
        "progress": 0.7,
        "totalStudents": 40,
        "image":
            "https://storage.gps.com.eg/assets/1770025056fa04fa52-a2e5-476d-ae95-6b4832167f66.webp",
        "courses": [
          {
            "id": "course_007",
            "name": "كورس الإملاء",
            "students": [
              {
                "studentName": "مولر مجدي",
                "studentImage": "",
                "interactedAt": "2026-10-15T09:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "سارة عبدالله",
                "studentImage": "",
                "interactedAt": "2026-10-15T10:30:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "أحمد علي",
                "studentImage": "",
                "interactedAt": "2026-10-15T11:00:00.0000000",
                "type": "read",
              },
              {
                "studentName": "فاطمة حسين",
                "studentImage": "",
                "interactedAt": "2026-10-16T08:00:00.0000000",
                "type": "solved",
              },
            ],
          },
          {
            "id": "course_008",
            "name": "كورس النحو التطبيقي",
            "students": [
              {
                "studentName": "كريم وائل",
                "studentImage": "",
                "interactedAt": "2026-10-16T14:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "مريم سعيد",
                "studentImage": "",
                "interactedAt": "2026-10-16T15:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "علي رضا",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
          {
            "id": "course_009",
            "name": "كورس التدريبات",
            "students": [
              {
                "studentName": "حسام مجدي",
                "studentImage": "",
                "interactedAt": "2026-10-17T08:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "دينا طارق",
                "studentImage": "",
                "interactedAt": "2026-10-17T09:00:00.0000000",
                "type": "read",
              },
              {
                "studentName": "عمر محمود",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "ياسمين خالد",
                "studentImage": "",
                "interactedAt": "2026-10-17T10:30:00.0000000",
                "type": "solved",
              },
            ],
          },
        ],
      },
      "hw_004": {
        "id": "hw_004",
        "name": "واجب البلاغة - التشبيه",
        "subjectName": "اللغة العربية",
        "gradeName": "الصف الرابع الابتدائي",
        "startDate": "2026-10-12T00:00:00.0000000",
        "endDate": "2026-10-14T00:00:00.0000000",
        "status": "ready_to_send",
        "progress": 0.0,
        "totalStudents": 38,
        "image":
            "https://storage.gps.com.eg/assets/1770025056fa04fa52-a2e5-476d-ae95-6b4832167f66.webp",
        "courses": [
          {
            "id": "course_010",
            "name": "كورس البلاغة",
            "students": [
              {
                "studentName": "عبدالرحمن خالد",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "ليلى محمد",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "تامر إسماعيل",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
          {
            "id": "course_011",
            "name": "كورس التشبيه",
            "students": [
              {
                "studentName": "رانيا فؤاد",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "خالد سامي",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
          {
            "id": "course_012",
            "name": "كورس الاستعارة",
            "students": [
              {
                "studentName": "ندى حسن",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "سامح وجيه",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "ملك أشرف",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "باسم جمال",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
        ],
      },
      "hw_005": {
        "id": "hw_005",
        "name": "واجب الإعراب والتحليل",
        "subjectName": "اللغة العربية",
        "gradeName": "الصف الرابع الابتدائي",
        "startDate": "2026-10-10T00:00:00.0000000",
        "endDate": "2026-10-12T00:00:00.0000000",
        "status": "sent",
        "progress": 0.89,
        "totalStudents": 45,
        "image":
            "https://storage.gps.com.eg/assets/1770025056fa04fa52-a2e5-476d-ae95-6b4832167f66.webp",
        "courses": [
          {
            "id": "course_013",
            "name": "كورس الإعراب",
            "students": [
              {
                "studentName": "مولر مجدي",
                "studentImage": "",
                "interactedAt": "2026-10-10T08:15:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "هيثم أحمد",
                "studentImage": "",
                "interactedAt": "2026-10-10T09:30:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "ياسمين خالد",
                "studentImage": "",
                "interactedAt": "2026-10-10T10:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "سارة عبدالله",
                "studentImage": "",
                "interactedAt": "2026-10-11T08:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "أحمد علي",
                "studentImage": "",
                "interactedAt": "2026-10-11T09:00:00.0000000",
                "type": "read",
              },
            ],
          },
          {
            "id": "course_014",
            "name": "كورس التحليل",
            "students": [
              {
                "studentName": "فاطمة حسين",
                "studentImage": "",
                "interactedAt": "2026-10-11T10:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "يوسف إبراهيم",
                "studentImage": "",
                "interactedAt": "2026-10-11T11:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "نورا السيد",
                "studentImage": "",
                "interactedAt": "2026-10-11T12:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "كريم وائل",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
          {
            "id": "course_015",
            "name": "كورس المراجعة",
            "students": [
              {
                "studentName": "مريم سعيد",
                "studentImage": "",
                "interactedAt": "2026-10-12T08:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "علي رضا",
                "studentImage": "",
                "interactedAt": "2026-10-12T09:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "دينا طارق",
                "studentImage": "",
                "interactedAt": "2026-10-12T10:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "حسام مجدي",
                "studentImage": "",
                "interactedAt": "2026-10-12T11:00:00.0000000",
                "type": "read",
              },
              {
                "studentName": "عمر محمود",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
        ],
      },
      "hw_006": {
        "id": "hw_006",
        "name": "مراجعة شاملة - النصوص",
        "subjectName": "اللغة العربية",
        "gradeName": "الصف الرابع الابتدائي",
        "startDate": "2026-10-08T00:00:00.0000000",
        "endDate": "2026-10-10T00:00:00.0000000",
        "status": "sent",
        "progress": 0.83,
        "totalStudents": 42,
        "image":
            "https://storage.gps.com.eg/assets/1770025056fa04fa52-a2e5-476d-ae95-6b4832167f66.webp",
        "courses": [
          {
            "id": "course_016",
            "name": "كورس النصوص الأدبية",
            "students": [
              {
                "studentName": "مولر مجدي",
                "studentImage": "",
                "interactedAt": "2026-10-08T08:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "هيثم أحمد",
                "studentImage": "",
                "interactedAt": "2026-10-08T09:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "عمر محمود",
                "studentImage": "",
                "interactedAt": "2026-10-08T10:00:00.0000000",
                "type": "read",
              },
              {
                "studentName": "سارة عبدالله",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
            ],
          },
          {
            "id": "course_017",
            "name": "كورس الشعر",
            "students": [
              {
                "studentName": "أحمد علي",
                "studentImage": "",
                "interactedAt": "2026-10-09T08:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "فاطمة حسين",
                "studentImage": "",
                "interactedAt": "2026-10-09T09:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "يوسف إبراهيم",
                "studentImage": "",
                "interactedAt": "2026-10-09T10:00:00.0000000",
                "type": "solved",
              },
            ],
          },
          {
            "id": "course_018",
            "name": "كورس النثر",
            "students": [
              {
                "studentName": "نورا السيد",
                "studentImage": "",
                "interactedAt": "2026-10-09T11:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "كريم وائل",
                "studentImage": "",
                "interactedAt": "2026-10-09T14:00:00.0000000",
                "type": "solved",
              },
              {
                "studentName": "مريم سعيد",
                "studentImage": "",
                "interactedAt": "2026-10-10T08:00:00.0000000",
                "type": "read",
              },
              {
                "studentName": "علي رضا",
                "studentImage": "",
                "interactedAt": null,
                "type": "unread",
              },
              {
                "studentName": "دينا طارق",
                "studentImage": "",
                "interactedAt": "2026-10-10T10:00:00.0000000",
                "type": "solved",
              },
            ],
          },
        ],
      },
    };
  }

  // ─────────────────────────── Homework Courses ───────────────────────────

  Future<ApiResult<List<TeacherCoursesModel>>> getHomeworkCourses({String? subjectId, bool useMock = false,}) async {
    if (useMock) {
      await Future.delayed(const Duration(seconds: 1));
      return _getMockHomeworkCourses();
    }

    final result = await safeApiCall(
      () => _apiService.getTeacherCourses(subjectId: subjectId),
    );
    return result.when(
      success: (data) {
        return ApiResult.success(data: data ?? []);
      },
      failure: (error) => ApiResult.failure(error),
    );
  }

  // ─────────────────────────── Create Homework ───────────────────────────

  Future<ApiResult<dynamic>> createHomework(CreateHomeworkRequest request) async {
    final formData = await request.toFormData();
    final result = await safeApiCall(
      () => _apiService.createHomework(formData),
    );

    return result.when(
      success: (data) {
        return ApiResult.success(data: data);
      },
      failure: (error) => ApiResult.failure(error),
    );
  }

  // ─────────────────────────── Edit Homework ───────────────────────────

  Future<ApiResult<dynamic>> editHomework(String assignmentId, EditHomeworkRequest request) async {
    final formData = await request.toFormData();
    final result = await safeApiCall(
      () => _apiService.editCourseAssignment(assignmentId, formData),
    );

    return result.when(
      success: (data) {
        return ApiResult.success(data: null);
      },
      failure: (error) => ApiResult.failure(error),
    );
  }

  ApiResult<List<TeacherCoursesModel>> _getMockHomeworkCourses() {
    final mockJson = {
      "value": [
        {"id": "course_001", "name": "الفصل 3/1 - رياضيات"},
        {"id": "course_002", "name": "الفصل 3/2 - رياضيات"},
        {"id": "course_003", "name": "الفصل 3/3 - علوم"},
        {"id": "course_004", "name": "الفصل 3/4 - فيزياء"},
        {"id": "course_005", "name": "الفصل 3/5 - كيمياء"},
      ],
      "isSuccess": true,
      "status": 200,
    };

    final list = (mockJson['value'] as List<dynamic>)
        .map((e) => TeacherCoursesModel.fromJson(e as Map<String, dynamic>))
        .toList();

    return ApiResult.success(data: list);
  }

  // ─────────────────────────── Resend Homework ───────────────────────────

  Future<ApiResult<dynamic>> resendHomework(String assignmentId, CreateHomeworkRequest request) async {
    final formData = await request.toFormData();
    final result = await safeApiCall(
      () => _apiService.resendCourseAssignment(assignmentId, formData),
    );

    return result.when(
      success: (data) {
        return ApiResult.success(data: data);
      },
      failure: (error) => ApiResult.failure(error),
    );
  }
}
