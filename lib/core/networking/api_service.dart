import 'package:dio/dio.dart';
import 'package:el_moasser_app/core/models/success_response.dart';
import 'package:el_moasser_app/features/teacher_channel/data/model/channel_response.dart';
import 'package:el_moasser_app/features/teacher_exam/data/model/send_exam_args.dart';
import 'package:el_moasser_app/features/teacher_questions/data/models/teacher_questions.dart';
import '../../features/complete_account/data/model/stage_model.dart';
import '../../features/complete_account/data/model/teacher_track_model.dart';
import 'package:retrofit/retrofit.dart';

import '../../features/account_contact_settings/data/models/phone_verification_request.dart';
import '../../features/account_contact_settings/data/models/reset_phone_email_request.dart';
import '../../features/account_contact_settings/data/models/reset_phone_email_response.dart';
import '../../features/app_info/data/app_info_response.dart';
import '../../features/avatar_system/data/avatar_assets_response.dart';
import '../../features/boarding/data/models/on_boarding_response.dart';
import '../../features/bookmarks/data/model/bookmarks_response.dart';
import '../../features/child_subject_details/data/progress_chart_response.dart';
import '../../features/claim_points/data/models/claim_points_model.dart';
import '../../features/claim_points/data/models/claim_response_model.dart';
import '../../features/contact_us/data/models/contact_us_response.dart';
import '../../features/teacher_course_details/data/models/teacher_course_student_model.dart';
import '../../features/dictionary/data/models/dictionary_response.dart';
import '../../features/directorates/data/model/directorates_response.dart';
import '../../features/divisions/data/model/divisions_response.dart';
import '../../features/education_type/data/model/education_type_response.dart';
import '../../features/forget_password/data/model/check_otp_request.dart';
import '../../features/forget_password/data/model/check_otp_response.dart';
import '../../features/forget_password/data/model/reset_password_request.dart';
import '../../features/forget_password/data/model/send_otp_request.dart';
import '../../features/forget_password/data/model/send_otp_response.dart';
import '../../features/general_analytics/data/models/general_analytics_response.dart';
import '../../features/governorates/data/model/governorates_response.dart';
import '../../features/grades/data/model/grades_response.dart';
import '../../features/home/data/models/teacher_home_stats_model.dart';
import '../../features/quiz/data/models/course_exam_response.dart';
import '../../features/teacher_homework/data/model/homework_list_response.dart';
import '../../features/teacher_homework/data/model/homework_students_response.dart';
import '../../features/lesson_contents/data/models/lesson_contents_response.dart';
import '../../features/library/data/models/library_response.dart';
import '../../features/login/data/models/guest_login_model.dart';
import '../../features/login/data/models/login_request.dart';
import '../../features/login/data/models/login_response.dart';
import '../../features/los_library/student/data/models/learning_object_model.dart';
import '../../features/notifications/data/models/friend_request_response.dart';
import '../../features/notifications/data/models/notification_count_response.dart';
import '../../features/notifications/data/models/notification_response.dart';
import '../../features/profile/data/models/gamification_model.dart';
import '../../features/quiz/data/models/quiz_response.dart';
import '../../features/quiz/data/models/quiz_submit_response_model.dart';
import '../../features/quiz/data/models/video_data_response.dart';
import '../../features/reels/data/reels_response.dart';
import '../../features/register/data/models/register_request_body.dart';
import '../../features/register/data/models/resend_otp.dart';
import '../../features/register/data/models/separate_child_request.dart';
import '../../features/register/data/models/verify_otp.dart';
import '../../features/register/data/models/verify_otp_response.dart';
import '../../features/schools/data/model/schools_response.dart';
import '../../features/settings/data/models/change_password_request.dart';
import '../../features/share_rate_item/data/models/rate_item_request.dart';
import '../../features/slider/data/models/slider_model.dart';
import '../../features/study_plan/data/study_plan_model.dart';
import '../../features/subject_statistics/data/models/subject_statistics_model.dart';
import '../../features/subject_tree/data/models/subject_tree_response.dart';
import '../../features/assistant_teachers/data/models/course_moderator_model.dart';
import '../../features/subjects/data/model/subject_list_response.dart'
    hide TrackModel;
import '../../features/systems/data/model/system_response.dart';
import '../../features/teacher_courses/data/models/teacher_courses.dart';
import '../../features/student_courses/data/models/student_course_model.dart';
import '../../features/teacher_exam/data/model/exam_details_response.dart';
import '../../features/teacher_exam/data/model/exams_response.dart';
import '../../features/teacher_exam/data/model/quiz_tracker_model.dart';
import '../../features/technical_support_and_complaints/data/models/faqs_response.dart';
import '../../features/weekly_competition/data/models/gift_subject_response.dart';
import '../../features/weekly_competition/data/models/weekly_competition_response.dart';
import '../models/empty_response_model.dart';
import '../models/verify_password_request.dart';
import '../../features/course_student_details/data/models/student_interaction_model.dart';
import '../../features/course_student_details/data/models/weekly_stats_model.dart';
import '../../features/teacher_course_details/data/model/course_ranking_model.dart';
import 'api_constants.dart';
import 'api_response_model.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String? baseUrl}) = _ApiService;

  // Endpoints are grouped roughly by domain. The order is historical — new
  // calls were appended as features landed — so a heading marks a run of
  // related endpoints rather than a strict boundary. Adding a call next to its
  // neighbours beats appending to the end.

  // ─────────────── Forget password ───────────────

  @POST(ApiConstants.sendOtp)
  Future<ApiResponse<SendOtpResponse>> sendOtp(
    @Body() SendOtpRequest sendOtpRequest,
  );

  @POST(ApiConstants.checkOtp)
  Future<ApiResponse<CheckOtpResponse>> checkOtp(
    @Body() CheckOtpRequest checkOtpRequest,
  );

  @POST(ApiConstants.resetPassword)
  Future<ApiResponse<EmptyResponse>> resetPassword(
    @Body() ResetPasswordRequest resetPasswordRequest,
  );

  // ─────────────── Lookups ───────────────

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<EductionTypeModel>>> getEducationTypes(
    @Query("set") String type,
  );

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<GradesModel>>> getGrades(@Query("set") String type);

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<SystemsModel>>> getSystems(@Query("set") String type);

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<DivisionsModel>>> getDivisions(
    @Query("set") String type,
  );

  // ─────────────── Authentication & registration ───────────────

  @POST(ApiConstants.verifyOtp)
  Future<ApiResponse<VerifyOTPResponse>> verifyAccount(
    @Body() VerifyOtpRequestBody verifyOtpRequestBody,
  );

  @POST(ApiConstants.resendPhoneOtp)
  Future<ApiResponse<VerifyOTPResponse>> resendPhoneOtp(
    @Body() ResentOTPModel resendOTPModel,
  );

  @POST(ApiConstants.login)
  Future<ApiResponse<LoginDataModel>> login(
    @Body() LoginRequest loginRequestBody,
    @Header('fcm-token') String fcmToken,
  );

  @POST(ApiConstants.loginGuest)
  Future<ApiResponse<LoginDataModel>> loginGuest(
    @Body() GuestLoginModel guestLoginModel,
    @Header('fcm-token') String fcmToken,
  );

  @POST(ApiConstants.register)
  Future<ApiResponse<LoginDataModel>> register(
    @Body() RegisterRequestBody registerRequestBody,
    @Header("fcm_token") String fcmToken,
  );

  // ─────────────── Onboarding, app config & locations ───────────────

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<OnBoardingModel>>> getOnBoarding(
    @Query("set") String type,
  );

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<AppInfoModel>>> getAppInfo(@Query("set") String type);

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<GovernoratesModel>>> getGovernorates(
    @Query("set") String type,
  );

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<DirectoratesModel>>> getDirectorates(
    @Query("set") String type,
    @Query("parentId") String parentId,
  );

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<SchoolsModel>>> getSchools(
    @Query("set") String type,
    @Query("parentId") String parentId,
  );

  // ─────────────── Avatars, account completion & session ───────────────

  @GET(ApiConstants.avatarAssets)
  Future<ApiResponse<AvatarAssetsModel>> getAvatarAssets();

  @PUT(ApiConstants.completeAccount)
  Future<ApiResponse<UserDataModel>> completeAccount(
    @Body() FormData formData,
    @Header("X-Child-Id") String? childId,
  );

  @POST(ApiConstants.refreshToken)
  Future<ApiResponse<LoginDataModel>> refreshToken(
    @Body() Map<String, dynamic> body,
  );

  // ─────────────── Notifications ───────────────

  @GET(ApiConstants.getNotifications)
  Future<ApiResponse<List<NotificationModel>>> getNotifications();

  @GET(ApiConstants.getCourseNotifications)
  Future<ApiResponse<List<NotificationModel>>> getCourseNotifications({
    @Query('courseId') String? courseId,
  });

  @PUT(ApiConstants.markNotificationViewed)
  Future<ApiResponse<EmptyResponse>> markNotificationViewed(
    @Path("id") String notificationId,
  );

  // ─────────────── Reels, sliders & general info ───────────────

  @GET(ApiConstants.getReels)
  Future<ApiResponse<ReelsResponse>> getReels(
    @Query("currentPage") int currentPage,
    @Query("perPage") int perPage,
  );

  @POST("${ApiConstants.makeReelsAsViewed}{reelId}/viewed")
  Future<ApiResponse<ReelsResponse>> makeReelsAsViewed(
    @Path("reelId") String reelsId,
  );

  @GET(ApiConstants.getGeneralInformation)
  Future<ApiResponse<GeneralInformationResponse>> getGeneralInformation();

  @GET(ApiConstants.getSliders)
  Future<ApiResponse<List<SliderModel>>> getSliders();

  // ─────────────── Subjects, terms & study plan ───────────────

  @GET(ApiConstants.getSubjectList)
  Future<ApiResponse<List<SubjectModel>>> getSubjectList(
    @Query('termKey') int? termKey,
  );

  @GET(ApiConstants.filterSubjects)
  Future<ApiResponse<List<SubjectModel>>> filterSubjects(
    @Query('termId') String? termId,
    @Query('trackId') String? trackId,
    @Query('gradeId') String? gradeId,
    @Query('name') String? name,
  );

  @GET(ApiConstants.getTerms)
  Future<ApiResponse<List<TermModel>>> getTerms(
    @Query("gradeId") String gradeId,
  );

  @GET(ApiConstants.getGiftSubjectList)
  Future<ApiResponse<GiftSubjectResponse>> getGiftSubjectList();

  @GET(ApiConstants.getStudyPlan)
  Future<ApiResponse<StudyPlanModel>> getStudyPlan(
    @Query("subjectId") String subjectId,
  );

  // ─────────────── Subject tree & learning objects ───────────────

  @GET("${ApiConstants.getSubjectTree}/{subjectId}")
  Future<ApiResponse<List<SubjectsTreeData>>> getSubjectTree(
    @Path("subjectId") String subjectId,
  );

  @GET("${ApiConstants.getLearningObject}/{nodeId}")
  Future<ApiResponse<List<LearningObjectModel>>> getLearningObject(
    @Path('nodeId') String nodeId,
  );
  
  @GET(ApiConstants.getQrCodeObject)
  Future<ApiResponse<List<LearningObjectModel>>> getQrCodeObject(@Path("code") String code);

  @GET("${ApiConstants.getSubjectStatistics}/{subjectId}")
  Future<ApiResponse<SubjectStatisticsModel>> getSubjectStatistics(
    @Path('subjectId') String nodeId,
  );

  @POST(ApiConstants.addScannedSubject)
  Future<ApiResponse<EmptyResponse>> addScannedSubject(
    @Body() Map<String, dynamic> body,
  );

  // ─────────────── Points, usage tracking & engagement ───────────────

  @POST(ApiConstants.claimPoints)
  Future<ApiResponse<ClaimResponseModel>> claimPoints(
    @Body() ClaimPointsModel claimPointsModel,
  );

  @POST(ApiConstants.setTime)
  Future<ApiResponse<EmptyResponse>> setTime(
    @Path("id") String loID,
    @Body() Map<String, dynamic> data,
  );

  @POST("${ApiConstants.accessLearningObject}/{loId}/access")
  Future<ApiResponse<EmptyResponse>> accessLearningObject(
    @Path("loId") String loId,
  );

  @GET(ApiConstants.getLibraryContent)
  Future<ApiResponse<LibraryResponse>> getLibraryContent(
      {@Query('refresh_cache') bool refreshCache = false});

  // ─────────────── Quizzes, video & analytics ───────────────

  @GET("${ApiConstants.getQuiz}{loId}/questions")
  Future<ApiResponse<QuizResponse>> getQuiz(@Path("loId") String loId);

  @GET("${ApiConstants.getVideoData}{loId}/interactive-questions")
  Future<ApiResponse<VideoDataResponse>> getVideoData(
    @Path("loId") String loId,
  );

  @GET(ApiConstants.getGeneralStatistics)
  Future<ApiResponse<GeneralAnalyticsResponse>> getGeneralStatistics(
    @Query('termKey') int? termKey,
  );

  @GET(ApiConstants.getLastActivities)
  Future<ApiResponse<List<LearningObjectModel>>> getLastActivities();

  @POST(ApiConstants.deductPoints)
  Future<ApiResponse<EmptyResponse>> deductPoints(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.rateItem)
  Future<ApiResponse<EmptyResponse>> rateItem(
    @Path("id") String itemID,
    @Body() RateItemRequest rateItemRequest,
  );

  @POST(ApiConstants.bookmarkItem)
  Future<ApiResponse<bool>> bookmarkItem(@Body() Map<String, dynamic> body);

  @GET(ApiConstants.getDictionaryData)
  Future<ApiResponse<List<DictionaryDataModel>>> getDictionaryData(
    @Path('learningObjectId') String learningObjectId,
  );

  @POST("${ApiConstants.submitGPSQuiz}{loId}/submit-quiz")
  Future<ApiResponse<QuizSubmitResponseModel>> submitGPSQuiz(
    @Path("loId") String loId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.getQuizResultChart)
  Future<ApiResponse<QuizSubmitResponseModel>> getQuizLastAttempts(
    @Path("learningObjectId") String loId,
  );

  @GET(ApiConstants.getGamification)
  Future<ApiResponse<GamificationModel>> getGamification();

  @GET(ApiConstants.getLoData)
  Future<ApiResponse<LearningObjectModel>> getLoData(@Path("id") String loId);

  // ─────────────── Account settings, profile & support ───────────────

  @POST(ApiConstants.deleteAccount)
  Future<ApiResponse<EmptyResponse>> deleteAccount(
    @Body() Map<String, dynamic> body,
  );

  @POST(ApiConstants.changePassword)
  Future<ApiResponse<EmptyResponse>> changePassword(
    @Body() ChangePasswordRequest request,
  );

  @POST(ApiConstants.applyReferralCode)
  Future<ApiResponse<EmptyResponse>> applyReferralCode(
    @Query('referralCode') String referralCode,
  );

  @POST(ApiConstants.updatePhoneEmail)
  Future<ApiResponse<ResetPhoneEmailResponse>> updatePhoneEmail(
    @Body() ResetPhoneEmailRequest request,
  );

  @POST(ApiConstants.verifyPhoneEmail)
  Future<ApiResponse<EmptyResponse>> verifyPhoneEmail(
    @Body() VerifyPhoneEmailRequest request,
  );

  @GET(ApiConstants.getFaqs)
  Future<ApiResponse<List<FaqsResponse>>> getFaqs();

  @PUT(ApiConstants.updateProfile)
  Future<ApiResponse<UserDataModel>> updateProfile(@Body() FormData request);

  @GET(ApiConstants.getContactUs)
  Future<ApiResponse<ContactUsResponse>> getContactUs();

  @POST(ApiConstants.phoneVerification)
  Future<ApiResponse<void>> phoneVerification(
    @Body() PhoneVerificationRequest request,
  );

  // ─────────────── Weekly competition, bookmarks & gamification ───────────────

  @GET(ApiConstants.getCompetition)
  Future<ApiResponse<WeeklyCompetitionResponse>> getCompetition();

  @GET(ApiConstants.getBookmarks)
  Future<ApiResponse<BookmarksResponse>> getBookmarks();

  @GET(ApiConstants.getParents)
  Future<ApiResponse<List<UserDataModel>>> getParents();

  @GET(ApiConstants.getProfile)
  Future<ApiResponse<UserDataModel>> getProfile();

  @POST(ApiConstants.claimWeeklyCompetition)
  Future<ApiResponse<void>> claimWeeklyCompetition(
    @Path("id") String weeklyCompetition,
  );

  @POST(ApiConstants.redeemGift)
  Future<ApiResponse<void>> redeemGift(@Body() Map<String, dynamic> body);

  @PUT(ApiConstants.notificationsRespond)
  Future<ApiResponse<void>> notificationsRespond(
    @Path("notificationId") String notificationId,
    @Body() FriendRequestResponseModel friendRequestResponseModel,
  );

  // ─────────────── Persons, linked accounts & children ───────────────

  @GET(ApiConstants.searchForPerson)
  Future<ApiResponse<List<UserDataModel>>> searchForPerson(
    @Query('searchKey') String key,
  );

  @GET(ApiConstants.searchForTeacher)
  Future<ApiResponse<List<UserDataModel>>> searchForTeacher(
    @Query('searchKey') String key,
  );

  @GET(ApiConstants.getLinkedUsers)
  Future<ApiResponse<List<UserDataModel>>> getLinkedUsers();

  @POST(ApiConstants.sendAddRequest)
  Future<ApiResponse<SuccessResponse>> sendAddRequest(
    @Body() Map<String, dynamic> targetUser,
  );

  @POST(ApiConstants.createDependentChild)
  Future<ApiResponse<UserDataModel>> createDependentChild(
    @Body() Map<String, dynamic> child,
    @Header('skip-child-id') bool skipChildId,
  );

  @POST(ApiConstants.verifyPassword)
  Future<ApiResponse<bool>> verifyPassword(
    @Body() VerifyPasswordRequest verifyPasswordRequest,
  );

  @DELETE(ApiConstants.unlinkDependents)
  Future<ApiResponse<void>> unlinkDependents(
    @Path("studentId") String studentId,
    @Header('skip-child-id') bool skipChildId,
  );

  @POST(ApiConstants.separateChild)
  Future<ApiResponse<void>> separateChild(
    @Path("studentId") String studentId,
    @Body() SeparateChildRequest separateChildRequest,
    @Header('skip-child-id') bool skipChildId,
  );

  @POST(ApiConstants.activateChild)
  Future<ApiResponse<void>> activateChild();

  @GET(ApiConstants.getProgressChart)
  Future<ApiResponse<List<ProgressChartPeriod>>> getProgressChart(
    @Query('subjectId') String subjectId,
  );

  // ─────────────── Courses: membership & enrolment ───────────────

  @GET(ApiConstants.getTeacherCourses)
  Future<ApiResponse<List<TeacherCoursesModel>>> getTeacherCourses({
    @Query('subjectId') String? subjectId,
    @Query('gradeId') String? gradeId,
    @Query('termId') String? termId,
    @Query('isArchived') bool? isArchived,
  });

  @POST(ApiConstants.joinCourse)
  Future<ApiResponse<dynamic>> joinCourse(@Body() Map<String, dynamic> body);

  @GET(ApiConstants.getStudentCourses)
  Future<ApiResponse<List<StudentCourseModel>>> getStudentCourses({
    @Query('isArchived') bool? isArchived,
  });

  @DELETE(ApiConstants.leaveCourse)
  Future<ApiResponse<dynamic>> leaveCourse(@Path('id') String courseId);

  @POST(ApiConstants.toggleArchiveCourse)
  Future<ApiResponse<dynamic>> toggleArchiveCourse(@Path('id') String courseId);

  @GET(ApiConstants.getStudentAssignments)
  Future<ApiResponse<dynamic>> getStudentAssignments(
    @Path('id') String courseId,
  );

  @POST(ApiConstants.createHomework)
  @MultiPart()
  Future<ApiResponse<dynamic>> createHomework(@Body() FormData request);

  // ─────────────── Teacher onboarding: stages, tracks & subjects ───────────────

  @GET(ApiConstants.getLookups)
  Future<ApiResponse<List<StageModel>>> getStages(@Query("set") String type);

  @GET(ApiConstants.getTracks)
  Future<ApiResponse<List<TeacherTrackModel>>> getTracks(
    @Query("stageId") String stageId,
  );

  @POST(ApiConstants.getTeacherSubjects)
  Future<ApiResponse<bool>> saveTeacherSubjects(
    @Body() Map<String, dynamic> body,
  );

  // ─────────────── Course management & moderators ───────────────

  @POST(ApiConstants.createCourse)
  Future<ApiResponse<dynamic>> createCourse(@Body() Map<String, dynamic> body);

  @PUT("core/api/profiles/courses/{courseId}")
  Future<ApiResponse<dynamic>> updateCourse(
    @Path("courseId") String courseId,
    @Body() Map<String, dynamic> body,
  );

  @DELETE("core/api/profiles/courses/{courseId}")
  Future<ApiResponse<dynamic>> deleteCourse(@Path("courseId") String courseId);

  @POST(ApiConstants.inviteStudentToCourse)
  Future<ApiResponse<dynamic>> inviteStudentToCourse(
    @Path("courseId") String courseId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.getCourseModerators)
  Future<ApiResponse<CourseModeratorsResponse>> getCourseModerators(
    @Path('courseId') String courseId,
  );

  @POST(ApiConstants.addCourseModerator)
  Future<ApiResponse<CourseModeratorModel>> addCourseModerator(
    @Path("courseId") String courseId,
    @Body() Map<String, dynamic> body,
  );

  @DELETE(ApiConstants.deleteCourseModerator)
  Future<ApiResponse<dynamic>> deleteCourseModerator(
    @Path("courseId") String courseId,
    @Path("teacherId") String teacherId,
  );

  // ─────────────── Course channel ───────────────

  @GET(ApiConstants.getChannelMessages)
  Future<ApiResponse<ChannelResponse>> getChannelMessages(
    @Path('channelId') String channelId,
    @Query('PageNumber') int pageNumber,
    @Query('PageSize') int pageSize,
  );

  @POST(ApiConstants.sendChannelMessages)
  Future<ApiResponse<List<MessageModel>>> sendChannelMessages(
    @Body() FormData request,
  );

  @POST(ApiConstants.addMessageReaction)
  Future<ApiResponse<dynamic>> addMessageReaction(
    @Path('channelId') String channelId,
    @Path('messageId') String messageId,
  );

  @POST(ApiConstants.handleCourseInvite)
  Future<ApiResponse<void>> handleCourseInvite(
    @Path('requestId') String requestId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.getTeacherGrades)
  Future<ApiResponse<List<GradesModel>>> getTeacherGrades();

  // ─────────────── Assignments ───────────────

  @GET(ApiConstants.getCourseAssignments)
  Future<ApiResponse<HomeworkListResponse>> getCourseAssignments(
    @Query("PageNumber") int pageNumber,
    @Query("PageSize") int pageSize,
    @Query("courseId") String? courseId,
    @Query("isArchived") bool isArchived,
    // See getAllExams: the status filter belongs server side so a filtered page
    // is a full page, and the ordering with it so it spans the whole set.
    @Query("status") String? status,
    @Query("sortBy") String? sortBy,
  );

  @PUT(ApiConstants.editCourseAssignment)
  @MultiPart()
  Future<ApiResponse<void>> editCourseAssignment(
    @Path('assignmentId') String assignmentId,
    @Body() FormData data,
  );

  @POST(ApiConstants.resendCourseAssignment)
  @MultiPart()
  Future<ApiResponse<dynamic>> resendCourseAssignment(
    @Path('assignmentId') String assignmentId,
    @Body() FormData data,
  );

  @POST(ApiConstants.respondCourseAssignment)
  @MultiPart()
  Future<ApiResponse<dynamic>> respondCourseAssignment(
    @Path('assignmentId') String assignmentId,
    @Body() FormData data,
  );

  // ─────────────── Course ranking, students & their stats ───────────────

  @GET(ApiConstants.getCourseRanking)
  Future<ApiResponse<CourseRankingResponse>> getCourseRanking(
    @Path("id") String courseId,
    @Query("filter") String filter,
  );

  @GET(ApiConstants.getStudentCourseRanking)
  Future<ApiResponse<CourseRankingResponse>> getStudentCourseRanking(
    @Path("id") String courseId,
    @Query("filter") String filter,
  );

  @GET(ApiConstants.getHomeworkStudents)
  Future<ApiResponse<HomeworkStudentsResponse>> getHomeworkStudents(
    @Path('courseAssignmentId') String courseAssignmentId,
  );

  @POST(ApiConstants.notifyPerson)
  Future<ApiResponse<SuccessResponse>> notifyPerson(
    @Path("courseId") String courseId,
    @Path("studentId") String studentId,
    @Body() Map<String, dynamic> body,
  );

  @GET(ApiConstants.getTeacherCourseStudents)
  Future<ApiResponse<TeacherCourseStudentsResponse>> getTeacherCourseStudents(
    @Path("courseId") String courseId,
  );

  @GET(ApiConstants.getTeacherStudentsInCourse)
  Future<ApiResponse<List<TeacherCoursesModel>>> getTeacherStudentsInCourse(
    @Path("studentId") String studentId,
  );

  @GET(ApiConstants.getStudentWeeklyStats)
  Future<ApiResponse<WeeklyStatsModel>> getStudentWeeklyStats(
    @Path("courseId") String courseId,
    @Path("studentId") String studentId,
    @Query("chart") String chart,
  );

  @GET(ApiConstants.getStudentInteractions)
  Future<ApiResponse<StudentInteractionsResponse>> getStudentInteractions(
    @Path('courseId') String courseId,
    @Path('studentId') String studentId,
  );

  @GET(ApiConstants.getChildSubjectWeeklyStats)
  Future<ApiResponse<WeeklyStatsModel>> getChildSubjectWeeklyStats(
    @Path("subjectId") String subjectId,
    @Query("chart") String chart,
  );

  @GET(ApiConstants.getChildSubjectInteractions)
  Future<ApiResponse<StudentInteractionsResponse>> getChildSubjectInteractions(
    @Path('subjectId') String subjectId,
  );

  @GET(ApiConstants.getTeacherHomeStatistics)
  Future<ApiResponse<TeacherHomeStatsModel>> getTeacherHomeStatistics();

  @DELETE(ApiConstants.deleteStudentFromCourse)
  Future<ApiResponse<SuccessResponse>> deleteStudentFromCourse(
    @Path("courseId") String courseId,
    @Path("studentId") String studentId,
  );

  // ─────────────── Teacher question bank ───────────────

  @GET(ApiConstants.getTeacherQuestions)
  Future<ApiResponse<TeacherQuestionResponse>> getTeacherQuestions(
    @Query('pageNumber') int pageNumber,
    @Query('pageSize') int pageSize,
  );

  @GET(ApiConstants.getGpsQuestions)
  Future<ApiResponse<TeacherQuestionResponse>> getGpsQuestions(
    @Query('pageNumber') int pageNumber,
    @Query('pageSize') int pageSize,
    @Query('subjectId') String subjectId,
    @Query('nodeIds') List<String> nodeIds,
  );

  @POST(ApiConstants.getTeacherQuestions)
  Future<ApiResponse<SuccessResponse>> createQuestion(
    @Body() Map<String, dynamic> data,
  );

  @DELETE('${ApiConstants.getTeacherQuestions}/{id}')
  Future<ApiResponse<SuccessResponse>> deleteQuestion(
      @Path('id') String id
      );

  @PUT('${ApiConstants.updateQuestion}/{id}')
  Future<ApiResponse<SuccessResponse>> updateQuestion(
    @Path('id') String id,
    @Body() Map<String, dynamic> data,
  );

  @PUT(ApiConstants.updateQuestionAnswers)
  Future<ApiResponse<SuccessResponse>> updateQuestionAnswers(
    @Path('questionId') String questionId,
    @Body() dynamic data,
  );

  // ─────────────── Teacher exams & course quizzes ───────────────

  @GET(ApiConstants.getAllExams)
  Future<ApiResponse<ExamsResponse>> getAllExams(
    @Query("courseId") String? courseId,
    @Query('pageNumber') int pageNumber,
    @Query('pageSize') int pageSize,
    @Query('isArchived') bool isArchived,
    // Lifecycle status to narrow the page to. Filtering these lists in the app
    // instead broke pagination: a page of 20 could contribute a single matching
    // row, leaving the screen looking empty until the teacher scrolled.
    @Query('status') String? status,
    // Status priority as a comma-separated order, e.g. "sent,upcoming,draft".
    // Ordering in the app only ever sorted the pages already fetched, so the
    // list reshuffled as later pages arrived.
    @Query('sortBy') String? sortBy,
  );

  // ─────────────── Learning objects library ───────────────

  @GET(ApiConstants.learningObjects)
  Future<LOSLibraryResponse> getLearningObjects(
    @Query('pageNumber') int pageNumber,
    @Query('pageSize') int pageSize,
    @Query('termId') String? termId,
    @Query('gradeId') String? gradeId,
    @Query('subjectId') String? subjectId,
    @Query('typeId') String? typeId,
    @Query('search') String? search,
  );

  // ─────────────── Exam lifecycle: create, track, submit, archive ───────────────

  @POST(ApiConstants.createExam)
  Future<ApiResponse<SuccessResponse>> createExam(@Body() SendExamArgs data);

  @GET("${ApiConstants.getQuizTracker}/{courseQuizId}/tracker")
  Future<ApiResponse<QuizTrackerResponse>> getQuizTracker(
    @Path("courseQuizId") String courseQuizId,
  );


  @GET("${ApiConstants.getStudentQuizzesForCourse}/{courseId}")
  Future<ApiResponse<CourseExamResponse>> getStudentQuizzesForCourse(@Path("courseId") String courseId);
  @POST("${ApiConstants.getStudentQuizzesForCourse}/start")
  Future<ApiResponse<QuizResponse>> startQuizForCourse(
      @Query("courseQuizId") String courseQuizId
      );



  @POST(ApiConstants.submitTeacherQuiz)
  Future<ApiResponse<QuizSubmitResponseModel>> submitTeacherQuiz(
      @Path("submissionId") String submissionId,
      @Body() dynamic body,);


  @PATCH(ApiConstants.archiveQuiz)
  Future<ApiResponse<SuccessResponse>> archiveQuiz(
      @Path("courseQuiz") String submissionId,
      @Body() dynamic body,);

  @GET("${ApiConstants.getAllExams}/{quizId}")
  Future<ApiResponse<ExamDetailsModel>> getExamDetails(
      @Path("quizId") String quizId);

  @PUT("${ApiConstants.updateQuiz}/{quizId}")
  Future<ApiResponse<dynamic>> updateQuiz(
      @Path("quizId") String quizId,
      @Body() Map<String, dynamic> body,);

  @DELETE("${ApiConstants.deleteQuiz}/{courseQuizId}")
  Future<ApiResponse<SuccessResponse>> deleteQuiz(
      @Path("courseQuizId") String courseQuizId,);

  @POST("${ApiConstants.resendQuiz}/{quizId}/resend-to-course")
  Future<ApiResponse<dynamic>> resendQuiz(
      @Path("quizId") String quizId,
      @Body() Map<String, dynamic> body,);


  @POST(ApiConstants.verifyLogin)
  Future<ApiResponse<LoginDataModel>> verifyLogin(
      @Body() Map<String, dynamic> body,
      );
}
