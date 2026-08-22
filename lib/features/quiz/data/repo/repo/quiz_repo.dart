

import '../../../../../core/models/empty_response_model.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../../../core/networking/api_service.dart';
import '../../../../../core/networking/safe_call.dart';
import '../../models/course_exam_response.dart';
import '../../models/quiz_response.dart';
import '../../models/quiz_submit_response_model.dart';
import '../../models/video_data_response.dart';

class QuizRepo extends BaseRepository {
  final ApiService _apiService;

  QuizRepo(this._apiService);
  Future<ApiResult<QuizResponse>> getQuiz(String loId, {bool useMock = false,}) async {
    if (useMock) {
      return _getMockDataForQuiz();
    }
    return safeApiCall(() => _apiService.getQuiz(loId));
  }
  Future<ApiResult<QuizResponse>> startQuizForCourse(String courseQuizId) async {
    return safeApiCall(() => _apiService.startQuizForCourse(courseQuizId));
  }
  Future<ApiResult<CourseExamResponse>> getStudentQuizzesForCourse(String courseId,) async {

    return safeApiCall(() => _apiService.getStudentQuizzesForCourse(courseId));
  }

  Future<ApiResult<EmptyResponse>> deductPoints(String loId) async {
    return safeApiCall(
      () => _apiService.deductPoints({"learningObjectId": loId}),
    );
  }
  Future<ApiResult<QuizSubmitResponseModel>> submitGPSQuiz(String loId, Map<String,dynamic> body) async {

    return safeApiCall(() => _apiService.submitGPSQuiz(loId,body));
  }

  Future<ApiResult<QuizSubmitResponseModel>> submitTeacherQuiz(String submissionId, dynamic body) async {

    return safeApiCall(() => _apiService.submitTeacherQuiz(submissionId,body));
  }
  Future<ApiResult<QuizSubmitResponseModel>> getQuizLastAttempts(String loId) async {
    return safeApiCall(() => _apiService.getQuizLastAttempts(loId));
  }
  Future<ApiResult<VideoDataResponse>> getVideoData(String loId,{bool useMock = false,}) async {
    if (useMock) {
      return _getMockDataVideoQuestions();
    }
    return safeApiCall(() => _apiService.getVideoData(loId));
  }
}

Future<ApiResult<QuizResponse>> _getMockDataForQuiz() async {
  final mockJson = {
    "value": {
      "questions": [
        {
          "id": "b82fcdbc-ffd1-4b73-82a2-bf5c864931d3",
          "head": "اختر الإجابة الصحيحة",
          "body":
              "<div class='q-body' style='text-align:right;'><p style='font-weight:bold;color:#306CB2;'>احسب قيمة المعادلة التالية:</p><p><span class='math'>\\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}</span> اجب ثم اجب ثم اجب</p><p><img alt='equation pic' src='https://www.nicepng.com/png/full/505-5054011_open-quadratic-formula.png' width='100' height='80'/> واشرح الصورة التالية وحدد سطورها جنبها</p></div>",
          "answers": [
            {
              "id": "959ed1fc-8b1e-4ea7-8331-67be896be7e8",
              "answer": "<div style='text-align:right;'>الإختيار الأول</div>",
              "isCorrect": true,
              "letter": "أ",
            },
            {
              "id": "8d499e80-e9c1-444b-901d-bf308987cb52",
              "answer": "<div style='text-align:right;'>الإختيار الثاني</div>",
              "isCorrect": true,
              "letter": "ب",
            },
            {
              "id": "3",
              "answer": "<div style='text-align:right;'>الإختيار الثالث</div>",
              "isCorrect": false,
              "letter": "ج",
            },
            {
              "id": "4",
              "answer": "<div style='text-align:right;'>الإختيار الرابع</div>",
              "isCorrect": false,
              "letter": "د",
            },
          ],
          "answerHint":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
          "answerSteps":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
        },

        {
          "id": "0fc4031e-645f-4e06-a025-17e4479a6cfc",
          "head": "اختر الإجابة الصحيحة",
          "body":
              "<div class='q-body' style='text-align:right;'><p>مثال على تكامل:</p><p><span class='math'>\\int_{0}^{\\infty} e^{-x^2} dx = \\frac{\\sqrt{\\pi}}{2}</span></p></div>",
          "answers": [
            {
              "id": "1",
              "answer": "<div style='text-align:right;'>إجابة صحيحة</div>",
              "isCorrect": false,
              "letter": "أ",
            },
            {
              "id": "2",
              "answer": "<div style='text-align:right;'>إجابة خاطئة</div>",
              "isCorrect": true,
              "letter": "ب",
            },
          ],
          "answerHint":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
          "answerSteps":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
        },

        {
          "id": "da7d41ed-0166-4813-96f6-c2ef584feffa",
          "head": "اختر الإجابة الصحيحة",
          "body":
              "<div class='q-body' style='text-align:right;'><p>مجموع المتسلسلة:</p><p><span class='math'>\\sum_{i=1}^{n} i = \\frac{n(n+1)}{2}</span></p></div>",
          "answers": [
            {
              "id": "1",
              "answer": "<div style='text-align:right;'>إجابة صحيحة</div>",
              "isCorrect": true,
              "letter": "أ",
            },
            {
              "id": "2",
              "answer": "<div style='text-align:right;'>إجابة خاطئة</div>",
              "isCorrect": false,
              "letter": "ب",
            },
          ],
          "answerHint":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
          "answerSteps":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
        },

        {
          "id": "320b992e-cd27-49d2-94ed-79acc16f735e",
          "head": "اختر الإجابة الصحيحة",
          "body":
              "<div class='q-body' style='text-align:right;'><p>معادلة رياضية متقدمة:</p><p><span class='math'>\\lim_{x \\to 0} \\frac{\\sin x}{x} = 1</span></p></div>",
          "answers": [
            {
              "id": "1",
              "answer": "<div style='text-align:right;'>إجابة صحيحة</div>",
              "isCorrect": false,
              "letter": "أ",
            },
            {
              "id": "2",
              "answer": "<div style='text-align:right;'>إجابة خاطئة</div>",
              "isCorrect": true,
              "letter": "ب",
            },
          ],
          "answerHint":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
          "answerSteps":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
        },

        {
          "id": "d0092692-44fa-4389-bccd-d1b668d07295",
          "head": "اختر الإجابة الصحيحة",
          "body":
              "<div class='q-body' style='text-align:right;'><p>اختر الإجابة الصحيحة للسؤال 8</p></div>",
          "answers": [
            {
              "id": "1",
              "answer": "<div style='text-align:right;'>إجابة خاطئة</div>",
              "isCorrect": true,
              "letter": "أ",
            },
            {
              "id": "2",
              "answer": "<div style='text-align:right;'>إجابة صحيحة</div>",
              "isCorrect": false,
              "letter": "ب",
            },
          ],
          "answerHint":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
          "answerSteps":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
        },

        {
          "id": "a6fb2df3-d316-42b7-a417-993efba53e12",
          "head": "اختر الإجابة الصحيحة",
          "body":
              "<div class='q-body' style='text-align:right;'><p>اختر الإجابة الصحيحة للسؤال 3</p></div>",
          "answers": [
            {
              "id": "1",
              "answer": "<div style='text-align:right;'>إجابة خاطئة</div>",
              "isCorrect": false,
              "letter": "أ",
            },
            {
              "id": "2",
              "answer": "<div style='text-align:right;'>إجابة صحيحة</div>",
              "isCorrect": true,
              "letter": "ب",
            },
          ],
          "answerHint":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
          "answerSteps":
              " <p>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة، لقد تم توليد هذا النص من مولد النص العربى، حيث يمكنك أن تولد مثل هذا النص أو العديد من النصوص الأخرى إضافة إلى زيادة عدد الحروف التى يولدها التطبيق.<br> <img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt='img'/></p>",
        },
      ],
      "metadata": {
        "total": 10,
        "duration": 600,
        "deductionPoints": 1,
        "freeAttempts": 2,
      },
    },
    "isSuccess": true,
    "status": 200,
  };

  await Future.delayed(Duration(seconds: 1));
  return ApiResult.success(
    data: QuizResponse.fromJson(mockJson['value'] as Map<String, dynamic>),
  );
}

Future<ApiResult<VideoDataResponse>> _getMockDataVideoQuestions() async {

  final mockJson = {
    "value": {
      "questionGroupList": [
        {
          "stopAt": 3,
          "branchingQuestion":true,
          "backTo": null,
          "required": 1,
          "questions": [
            {
              "id": "b82fcdbc-ffd1-4b73-82a2-bf5c864931d3",
              "head": "اختر الإجابة الصحيحة",
              "body": "<div class='q-body' style='text-align:right; color:#FFFFFF;'><p style='font-weight:bold;'>احسب قيمة المعادلة التالية:</p><p><span class='math'>\\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}</span> اجب ثم اجب ثم اجب</p><p> واشرح الصورة التالية وحدد سطورها جنبها</p></div>",
              "answers": [
                {
                  "id": "959ed1fc-8b1e-4ea7-8331-67be896be7e8",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>الإختيار الأول</div>",
                  "isCorrect": true,
                  "letter": "أ",
                  "startAt": 4,
                },
                {
                  "id": "8d499e80-e9c1-444b-901d-bf308987cb52",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>الإختيار الثاني</div>",
                  "isCorrect": true,
                  "letter": "ب",
                  "startAt": 6,
                },
                {
                  "id": "3",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>الإختيار الثالث</div>",
                  "isCorrect": true,
                  "letter": "ج",
                  "startAt": 8,
                },
                {
                  "id": "4",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>الإختيار الرابع</div>",
                  "isCorrect": false,
                  "letter": "د",
                  "startAt": 10,
                }
              ],
              "answerHint": "<p style='color:#FFFFFF;'>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة.<br><img  src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100'  ></p>",
              "answerSteps": "<p style='color:#FFFFFF;'>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة.<br><img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' /></p>"
            },

          ]
        },
        {
          "stopAt": 20,
          "backTo": 15,
          "required": 1,
          "branchingQuestion":false,
          "questions": [
            {
              "id": "b82fcdbc-ffd1-4b73-82a2-bf5c864931d3",
              "head": "اختر الإجابة الصحيحة",
              "body": "<div class='q-body' style='text-align:right; color:#FFFFFF;'><p style='font-weight:bold;'>احسب قيمة المعادلة التالية:</p><p><span class='math'>\\frac{-b \\pm \\sqrt{b^2 - 4ac}}{2a}</span> اجب ثم اجب ثم اجب</p><p> واشرح الصورة التالية وحدد سطورها جنبها</p></div>",
              "answers": [
                {
                  "id": "959ed1fc-8b1e-4ea7-8331-67be896be7e8",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>الإختيار الأول</div>",
                  "isCorrect": true,
                  "letter": "أ"
                },
                {
                  "id": "8d499e80-e9c1-444b-901d-bf308987cb52",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>الإختيار الثاني</div>",
                  "isCorrect": false,
                  "letter": "ب"
                },
                {
                  "id": "3",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>الإختيار الثالث</div>",
                  "isCorrect": false,
                  "letter": "ج"
                },
                {
                  "id": "4",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>الإختيار الرابع</div>",
                  "isCorrect": false,
                  "letter": "د"
                }
              ],
              "answerHint": "<p style='color:#FFFFFF;'>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة.<br><img  src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100'  ></p>",
              "answerSteps": "<p style='color:#FFFFFF;'>هذا النص هو مثال لنص يمكن أن يستبدل في نفس المساحة.<br><img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' /></p>"
            },
            {
              "id": "0fc4031e-645f-4e06-a025-17e4479a6cfc",
              "head": "اختر الإجابة الصحيحة",
              "body": "<div class='q-body' style='text-align:right; color:#FFFFFF;'><p>مثال على تكامل:</p><p><span class='math'>\\int_{0}^{\\infty} e^{-x^2} dx = \\frac{\\sqrt{\\pi}}{2}</span></p></div>",
              "answers": [
                {
                  "id": "1",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>إجابة صحيحة</div>",
                  "isCorrect": false,
                  "letter": "أ"
                },
                {
                  "id": "2",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>إجابة خاطئة</div>",
                  "isCorrect": true,
                  "letter": "ب"
                }
              ],
              "answerHint": "<p style='color:#FFFFFF;'>هذا النص هو مثال لنص.<br><img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' alt=""/></p>",
              "answerSteps": "<p style='color:#FFFFFF;'>هذا النص هو مثال لنص.<br><img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100'/></p>"
            }
          ]
        },
        {
          "stopAt": 30,
          "backTo": 25,
          "branchingQuestion":false,
          "required": 0,
          "questions": [
            {
              "id": "320b992e-cd27-49d2-94ed-79acc16f735e",
              "head": "اختر الإجابة الصحيحة",
              "body": "<div class='q-body' style='text-align:right; color:#FFFFFF;'><p>معادلة رياضية متقدمة:</p><p><span class='math'>\\lim_{x \\to 0} \\frac{\\sin x}{x} = 1</span></p></div>",
              "answers": [
                {
                  "id": "1",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>إجابة صحيحة</div>",
                  "isCorrect": false,
                  "letter": "أ"
                },
                {
                  "id": "2",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>إجابة خاطئة</div>",
                  "isCorrect": true,
                  "letter": "ب"
                }
              ],
              "answerHint": "<p style='color:#FFFFFF;'>هذا النص مثال لنص.<br><img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' /></p>",
              "answerSteps": "<p style='color:#FFFFFF;'>هذا النص مثال لنص.<br><img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' /></p>"
            },
            {
              "id": "320b992e-cd27-49d2-94ed-79acc16f735e",
              "head": "اختر الإجابة الصحيحة222222",
              "body": "<div class='q-body' style='text-align:right; color:#FFFFFF;'><p>معادلة رياضية متقدمة:</p><p><span class='math'>\\lim_{x \\to 0} \\frac{\\sin x}{x} = 1</span></p></div>",
              "answers": [
                {
                  "id": "1",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>إجابة صحيحة</div>",
                  "isCorrect": false,
                  "letter": "أ"
                },
                {
                  "id": "2",
                  "answer": "<div style='text-align:right; color:#FFFFFF;'>إجابة خاطئة</div>",
                  "isCorrect": true,
                  "letter": "ب"
                }
              ],
              "answerHint": "<p style='color:#FFFFFF;'>هذا النص مثال لنص.<br><img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' /></p>",
              "answerSteps": "<p style='color:#FFFFFF;'>هذا النص مثال لنص.<br><img src='https://media.ekhtibarat.com/prod/questions/image/27465-hd.webp' width='100' /></p>"
            }
          ]
        }
      ]
    },
    "isSuccess": true,
    "status": 200,
  };

  await Future.delayed(Duration(seconds: 1));
  return ApiResult.success(
    data: VideoDataResponse.fromJson(mockJson['value'] as Map<String, dynamic>),
  );
}