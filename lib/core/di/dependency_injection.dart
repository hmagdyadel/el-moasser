import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:dio/dio.dart';

import 'package:el_moasser_app/features/teacher_exam/logic/add_exam/add_exams_cubit.dart';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/network_retry_service.dart';
import '../../features/account_contact_settings/data/repos/account_contact_settings_repo.dart';
import '../../features/assistant_teachers/data/repo/assistant_teachers_repo.dart';
import '../../features/assistant_teachers/logic/assistant_teachers_cubit.dart';
import '../../features/app_info/data/app_info_repo.dart';
import '../../features/app_info/logic/app_info_cubit.dart';
import '../../features/avatar_system/data/avatar_repo.dart';
import '../../features/avatar_system/logic/avatar_cubit.dart';
import '../../features/boarding/data/repo/onboarding_repo.dart';
import '../../features/boarding/logic/onboarding_cubit.dart';
import '../../features/bookmarks/data/repo/bookmarks_repo.dart';
import '../../features/bookmarks/logic/bookmarks_cubit.dart';
import '../../features/chat_bot/data/repo/chat_repo.dart';
import '../../features/chat_bot/logic/chat_cubit.dart';
import '../../features/child_subject_details/logic/child_subject_details_cubit.dart';
import '../../features/child_subject_details/logic/child_subject_class_cubit.dart';
import '../../features/child_subject_details/repo/child_subject_details_repo.dart';
import '../../features/claim_points/data/repo/claim_points_repo.dart';
import '../../features/claim_points/logic/claim_points_cubit.dart';
import '../../features/complete_account/data/repos/complete_account_repo.dart';
import '../../features/complete_account/data/repos/teacher_subjects_repo.dart';
import '../../features/complete_account/logic/complete_account_cubit.dart';
import '../../features/complete_account/logic/teacher_subjects_cubit.dart';
import '../../features/contact_us/data/repos/contact_us_repo.dart';
import '../../features/contact_us/logic/contact_us_cubit.dart';
import '../../features/course_student_details/data/repos/course_student_details_repo.dart';
import '../../features/course_student_details/logic/course_student_details_cubit.dart';
import '../../features/dictionary/data/repo/dictionary_repo.dart';
import '../../features/dictionary/logic/dictionary_cubit.dart';
import '../../features/directorates/data/repo/directorates_repo.dart';
import '../../features/directorates/logic/directorates_cubit.dart';
import '../../features/divisions/data/repo/divisions_repo.dart';
import '../../features/divisions/logic/divisions_cubit.dart';
import '../../features/education_type/data/repo/education_type_repo.dart';
import '../../features/education_type/logic/education_type_cubit.dart';
// import '../../features/exams/data/repo/exams_repo.dart';
// import '../../features/exams/logic/exams_cubit.dart';
import '../../features/forget_password/data/repo/forget_password_repo.dart';
import '../../features/forget_password/logic/forget_password_cubit.dart';
import '../../features/fraction_progress/logic/progress_cubit.dart';
import '../../features/general_analytics/data/repos/general_analytics_repo.dart';
import '../../features/general_analytics/logic/general_analytics_cubit.dart';
import '../../features/governorates/data/repo/governorates_repo.dart';
import '../../features/governorates/logic/governorates_cubit.dart';
import '../../features/grades/data/repo/grades_repo.dart';
import '../../features/grades/logic/grades_cubit.dart';

import '../../features/teacher_homework/data/repo/homework_repo.dart';
import '../../features/teacher_homework/logic/homework_cubit.dart';
import '../../features/home/data/repos/teacher_home_repo.dart';
import '../../features/home/logic/teacher_home_cubit.dart';
import '../../features/landing/logic/landing_cubit.dart';
import '../../features/lesson_contents/data/repos/lesson_contents_repo.dart';
import '../../features/lesson_contents/logic/lesson_contents_cubit.dart';
import '../../features/library/data/repos/library_repo.dart';
import '../../features/library/logic/library_cubit.dart';
import '../../features/login/data/repos/login_repo.dart';
import '../../features/login/logic/login_cubit.dart';
import '../../features/los_library/student/data/repos/los_library_repo.dart';
import '../../features/los_library/student/logic/los_library_cubit.dart';
import '../../features/notifications/data/repo/notification_repo.dart';
import '../../features/notifications/logic/notification_cubit.dart';
import '../../features/persons/data/repo/persons_repo.dart';
import '../../features/persons/logic/persons_cubit.dart';
import '../../features/profile/data/repos/profile_repo.dart';
import '../../features/profile/logic/profile_cubit.dart';
import '../../features/quiz/data/repo/repo/quiz_repo.dart';
import '../../features/quiz/logic/quiz_cubit.dart';
import '../../features/reels/data/reels_repo.dart';
import '../../features/reels/logic/reels_cubit.dart';
import '../../features/register/data/repos/register_repo.dart';
import '../../features/register/logic/register_cubit.dart';
import '../../features/register_teacher/data/repos/register_teacher_repo.dart';
import '../../features/register_teacher/logic/register_teacher_cubit.dart';
import '../../features/schools/data/repo/schools_repo.dart';
import '../../features/schools/logic/schools_cubit.dart';
import '../../features/settings/data/repos/settings_repo.dart';
import '../../features/settings/logic/settings_cubit.dart';
import '../../features/share_rate_item/data/repo/share_rate_item_repo.dart';
import '../../features/share_rate_item/logic/share_rate_item_cubit.dart';
//import '../../features/settings/data/repo/settings_repo.dart';
//import '../../features/settings/logic/settings_cubit.dart';
import '../../features/slider/data/datasources/slider_remote_data_source.dart';
import '../../features/slider/data/repositories/slider_repository_impl.dart';
import '../../features/slider/domain/repositories/slider_repository.dart';
import '../../features/slider/domain/usecases/get_public_sliders.dart';
import '../../features/slider/presentation/logic/slider_cubit.dart';
import '../../features/study_plan/data/study_plan_repo.dart';
import '../../features/study_plan/logic/study_plan_cubit.dart';
import '../../features/subject_statistics/data/repos/subject_statistics_repos.dart';
import '../../features/subject_statistics/logic/subject_statistics_cubit.dart';
import '../../features/subject_tree/data/repos/subject_repo.dart';
import '../../features/subject_tree/logic/subject_tree_cubit.dart';
import '../../features/subjects/data/repos/subject_repo.dart';
import '../../features/subjects/logic/scan_subject_cubit.dart';
import '../../features/subjects/logic/subject_cubit.dart';

import '../../features/systems/data/repo/systems_repo.dart';
import '../../features/systems/logic/systems_cubit.dart';
import '../../features/teacher_channel/data/repo/channel_repo.dart';
import '../../features/teacher_channel/logic/channel_cubit.dart' show ChannelCubit;
import '../../features/teacher_courses/data/repos/teacher_courses_main_repo.dart';
import '../../features/teacher_courses/logic/teacher_courses_main_cubit.dart';
import '../../features/teacher_courses/logic/create_course/create_course_cubit.dart';
import '../../features/teacher_courses/logic/edit_course/edit_course_cubit.dart';

import '../../features/student_courses/data/repos/student_courses_repo.dart';
import '../../features/student_courses/logic/student_courses_cubit.dart';
import '../../features/student_courses/logic/student_assignments_cubit.dart';

import '../../features/teacher_course_details/data/repo/course_ranking_repo.dart';
import '../../features/teacher_course_details/logic/course_ranking_cubit.dart';

import '../../features/teacher_course_details/data/repo/course_students_repo.dart';
import '../../features/teacher_course_details/logic/course_students/course_students_cubit.dart';

import '../../features/teacher_exam/data/repo/exams_repo.dart';
import '../../features/teacher_exam/logic/exams_list/exams_cubit.dart';
import '../../features/teacher_exam/logic/quiz_tracker/quiz_tracker_cubit.dart';
import '../../features/teacher_questions/data/repos/teacher_questions_repo.dart';
import '../../features/teacher_questions/logic/add_question_cubit.dart';
import '../../features/teacher_questions/logic/teacher_questions_cubit.dart';
import '../../features/technical_support_and_complaints/data/repos/technical_support_and_complaints_repo.dart';
import '../../features/technical_support_and_complaints/logic/technical_support_and_complaints_cubit.dart';
import '../../features/video_player/logic/video_player_cubit.dart';
import '../../features/weekly_competition/data/repo/competition_repo.dart';
import '../../features/weekly_competition/logic/competition_cubit.dart';
import '../helpers/storage_utilities.dart';
import '../networking/api_service.dart';
import '../networking/auth_manger.dart';
import '../networking/dio_factory.dart';
import '../../features/deep_link/data/repos/deep_link_repo.dart';
import '../../features/deep_link/logic/deep_link_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupGetIt() async {
  //final totalStopwatch = Stopwatch()..start();
  await _handleFirstInstall();
  // 1️⃣ Register async services (lazy, heavy ones will init later)
  _registerAsyncServices();
  //print('✅ Async services registered in ${totalStopwatch.elapsedMilliseconds} ms');

  // 2️⃣ Register sync services
  _registerSyncServices();
  // print('✅ Sync services registered in ${totalStopwatch.elapsedMilliseconds} ms');

  // 3️⃣ Register feature modules
  _registerFeatureModules();
  //print('✅ Feature modules registered in ${totalStopwatch.elapsedMilliseconds} ms');

  // 4️⃣ Wait only for critical services needed at startup
  await getIt.isReady<Dio>();
  await getIt.isReady<ApiService>();
  // totalStopwatch.stop();
  // print('✅ Initial GetIt setup completed in ${totalStopwatch.elapsedMilliseconds} ms');
}

/// Async services
void _registerAsyncServices() {
  // getIt.registerLazySingletonAsync<NetworkConnectivityService>(() async {
  //   final service = NetworkConnectivityService.instance;
  //   await service.initialize();
  //   return service;
  // });

  getIt.registerLazySingletonAsync<Dio>(() => DioFactory.getDio());
  getIt.registerLazySingletonAsync<ApiService>(
    () async => ApiService(await getIt.getAsync<Dio>()),
  );
}

/// Sync singletons
void _registerSyncServices() {
  NetworkRetryService.instance;
  getIt.registerLazySingleton<AuthManager>(() => AuthManager());
  getIt.registerLazySingleton<AppInfoRepo>(() => AppInfoRepo(getIt()));
  getIt.registerFactory<AppInfoCubit>(() => AppInfoCubit(getIt()));
  //getIt.registerLazySingleton<LocalizationCubit>(() => LocalizationCubit());
}

/// Feature modules (all your repos and cubits)
void _registerFeatureModules() {
  // Login
  getIt.registerLazySingleton<LoginRepository>(() => LoginRepoImpl(getIt()));

  // Register the cubit
  getIt.registerFactory<LoginCubit>(() => LoginCubit(getIt()));

  // Register
  getIt.registerLazySingleton<RegisterRepo>(() => RegisterRepo(getIt()));
  getIt.registerFactory<RegisterCubit>(() => RegisterCubit(getIt()));

  // Onboarding
  getIt.registerLazySingleton<OnboardingRepo>(() => OnboardingRepo(getIt()));
  getIt.registerFactory<OnboardingCubit>(() => OnboardingCubit(getIt()));

  // Forget Password
  getIt.registerLazySingleton<ForgetPasswordRepo>(
    () => ForgetPasswordRepo(getIt()),
  );
  getIt.registerFactory<ForgetPasswordCubit>(
    () => ForgetPasswordCubit(getIt()),
  );

  // Landing
  getIt.registerFactory<LandingCubit>(() => LandingCubit());

  // Education Type
  getIt.registerLazySingleton<EducationTypeRepo>(
    () => EducationTypeRepo(getIt()),
  );
  getIt.registerFactory<EducationTypeCubit>(() => EducationTypeCubit(getIt()));

  // Grades
  getIt.registerLazySingleton<EducationGradesRepo>(
    () => EducationGradesRepo(getIt()),
  );
  getIt.registerFactory<GradesCubit>(() => GradesCubit(getIt()));

  //progress bar
  getIt.registerFactory<CompletionProgressCubit>(
    () => CompletionProgressCubit(),
  );

  // Levels
  // getIt.registerLazySingleton<LevelsRepo>(() => LevelsRepo(getIt()));
  // getIt.registerFactory<LevelsCubit>(() => LevelsCubit(getIt()));

  // Governorates
  getIt.registerLazySingleton<GovernoratesRepo>(
    () => GovernoratesRepo(getIt()),
  );
  getIt.registerFactory<GovernoratesCubit>(() => GovernoratesCubit(getIt()));

  // Directorates
  getIt.registerLazySingleton<DirectoratesRepo>(
    () => DirectoratesRepo(getIt()),
  );
  getIt.registerFactory<DirectoratesCubit>(() => DirectoratesCubit(getIt()));

  // Schools
  getIt.registerLazySingleton<SchoolsRepo>(() => SchoolsRepo(getIt()));
  getIt.registerFactory<SchoolsCubit>(() => SchoolsCubit(getIt()));

  // Notifications
  getIt.registerLazySingleton<NotificationRepo>(
    () => NotificationRepo(getIt()),
  );
  getIt.registerFactory<NotificationCubit>(() => NotificationCubit(getIt()));

  // Sliders
  getIt.registerLazySingleton<SliderRemoteDataSource>(
    () => SliderRemoteDataSource(getIt()),
  );
  getIt.registerLazySingleton<SliderRepository>(
    () => SliderRepositoryImpl(getIt()),
  );
  getIt.registerFactory<GetPublicSlidersUseCase>(
    () => GetPublicSlidersUseCase(getIt()),
  );
  getIt.registerFactory<SliderCubit>(() => SliderCubit(getIt()));

  // Los Library
  getIt.registerLazySingleton<LosLibraryRepo>(() => LosLibraryRepo(getIt()));
  getIt.registerFactory<LosLibraryCubit>(() => LosLibraryCubit(getIt()));

  // Settings
  //getIt.registerLazySingleton<SettingsRepo>(() => SettingsRepo(getIt()));
  //getIt.registerFactory<SettingsCubit>(() => SettingsCubit(getIt()));

  // Technical Support
  getIt.registerLazySingleton<TechnicalSupportAndComplaintsRepo>(
    () => TechnicalSupportAndComplaintsRepo(getIt()),
  );
  getIt.registerFactory<TechnicalSupportAndComplaintsCubit>(
    () => TechnicalSupportAndComplaintsCubit(getIt()),
  );

  // Dictionary
  getIt.registerLazySingleton<DictionaryRepo>(() => DictionaryRepo(getIt()));
  getIt.registerFactory<DictionaryCubit>(() => DictionaryCubit(getIt()));

  // Teacher Home Statistics
  getIt.registerLazySingleton<TeacherHomeRepo>(() => TeacherHomeRepo(getIt()));
  getIt.registerFactory<TeacherHomeCubit>(() => TeacherHomeCubit(getIt()));

  // Subject
  getIt.registerLazySingleton<SubjectRepo>(() => SubjectRepo(getIt()));
  getIt.registerFactory<SubjectCubit>(() => SubjectCubit(getIt()));
  getIt.registerFactory<ScanSubjectCubit>(() => ScanSubjectCubit(getIt()));

  // Subject Tree
  getIt.registerLazySingleton<SubjectTreeRepo>(() => SubjectTreeRepo(getIt()));
  getIt.registerFactory<SubjectTreeCubit>(() => SubjectTreeCubit(getIt()));

  // Lesson Contents
  getIt.registerLazySingleton<LessonContentsRepo>(
    () => LessonContentsRepo(getIt()),
  );
  getIt.registerLazySingleton<LessonContentsCubit>(
    () => LessonContentsCubit(getIt()),
  );

  // Questions
  getIt.registerLazySingleton<QuizRepo>(() => QuizRepo(getIt()));
  getIt.registerFactory<QuizCubit>(() => QuizCubit(getIt()));

  // // Exams
  // getIt.registerLazySingleton<ExamsRepo>(() => ExamsRepo(getIt()));
  // getIt.registerFactory<ExamsCubit>(() => ExamsCubit(getIt()));

  // Bookmarks
  getIt.registerLazySingleton<BookmarksRepo>(() => BookmarksRepo(getIt()));
  getIt.registerFactory<BookmarksCubit>(() => BookmarksCubit(getIt()));

  // Profile
  getIt.registerLazySingleton<ProfileRepo>(() => ProfileRepo(getIt()));
  getIt.registerFactory<ProfileCubit>(() => ProfileCubit(getIt()));

  // systems
  getIt.registerLazySingleton<SystemsRepo>(() => SystemsRepo(getIt()));
  getIt.registerFactory<SystemsCubit>(() => SystemsCubit(getIt()));

  // divisions
  getIt.registerLazySingleton<DivisionsRepo>(() => DivisionsRepo(getIt()));
  getIt.registerFactory<DivisionsCubit>(() => DivisionsCubit(getIt()));

  //videoPlayer
  getIt.registerFactory<VideoPlayerCubit>(() => VideoPlayerCubit(getIt()));

  // avatar system
  getIt.registerLazySingleton<AvatarRepo>(() => AvatarRepo(getIt()));
  getIt.registerFactory<AvatarCubit>(() => AvatarCubit(getIt()));

  // CompleteAccountCubit system
  getIt.registerLazySingleton<CompleteAccountRepo>(
    () => CompleteAccountRepo(getIt()),
  );
  getIt.registerFactory<CompleteAccountCubit>(
    () => CompleteAccountCubit(getIt()),
  );

  // Teacher Subjects
  getIt.registerLazySingleton<TeacherSubjectsRepo>(
    () => TeacherSubjectsRepo(getIt()),
  );
  getIt.registerFactory<TeacherSubjectsCubit>(
    () => TeacherSubjectsCubit(getIt()),
  );

  // reels
  getIt.registerLazySingleton<ReelsRepo>(() => ReelsRepo(getIt()));
  getIt.registerLazySingleton<ReelsCubit>(() => ReelsCubit(getIt()));

  // studyPlan
  getIt.registerLazySingleton<StudyPlanRepo>(() => StudyPlanRepo(getIt()));
  getIt.registerLazySingleton<StudyPlanCubit>(() => StudyPlanCubit(getIt()));

  // subject Statistics
  getIt.registerLazySingleton<SubjectStatisticsRepos>(
    () => SubjectStatisticsRepos(getIt()),
  );
  getIt.registerLazySingleton<SubjectStatisticsCubit>(
    () => SubjectStatisticsCubit(getIt()),
  );

  // Claim Points
  getIt.registerLazySingleton<ClaimPointsRepo>(() => ClaimPointsRepo(getIt()));
  getIt.registerFactory<ClaimPointsCubit>(() => ClaimPointsCubit(getIt()));

  // Library
  getIt.registerLazySingleton<LibraryRepo>(() => LibraryRepo(getIt()));
  getIt.registerFactory<LibraryCubit>(() => LibraryCubit(getIt()));

  // General Analytics
  getIt.registerLazySingleton<GeneralAnalyticsRepo>(
    () => GeneralAnalyticsRepo(getIt()),
  );
  getIt.registerFactory<GeneralAnalyticsCubit>(
    () => GeneralAnalyticsCubit(getIt()),
  );

  // Share and rate item
  getIt.registerLazySingleton<ShareRateItemRepo>(
    () => ShareRateItemRepo(getIt()),
  );
  getIt.registerFactory<ShareRateItemCubit>(() => ShareRateItemCubit(getIt()));

  // parents
  getIt.registerLazySingleton<PersonsRepo>(() => PersonsRepo(getIt()));
  getIt.registerFactory<PersonsCubit>(() => PersonsCubit(getIt()));

  // assistant teachers
  getIt.registerLazySingleton<AssistantTeachersRepo>(() => AssistantTeachersRepo(getIt()));
  getIt.registerFactory<AssistantTeachersCubit>(() => AssistantTeachersCubit(getIt()));

  // settings
  getIt.registerLazySingleton<SettingsRepo>(() => SettingsRepo(getIt()));
  getIt.registerFactory<SettingsCubit>(() => SettingsCubit(getIt()));

  // Account Contact Settings
  getIt.registerLazySingleton<AccountContactSettingsRepo>(
    () => AccountContactSettingsRepo(getIt()),
  );

  // Contact Us
  getIt.registerLazySingleton<ContactUsRepo>(() => ContactUsRepo(getIt()));
  getIt.registerFactory<ContactUsCubit>(() => ContactUsCubit(getIt()));

  // Competition
  getIt.registerLazySingleton<CompetitionRepo>(() => CompetitionRepo(getIt()));
  getIt.registerFactory<CompetitionCubit>(() => CompetitionCubit(getIt()));

  // // Children
  // getIt.registerLazySingleton<ChildrenRepo>(() => ChildrenRepo(getIt()));
  // getIt.registerFactory<ChildrenCubit>(() => ChildrenCubit(getIt()));
  
  // Deep Link
  getIt.registerLazySingleton<DeepLinkRepo>(() => DeepLinkRepo(getIt()));
  getIt.registerFactory<DeepLinkCubit>(() => DeepLinkCubit(getIt()));

  // chat
  getIt.registerLazySingleton<ChatRepo>(() => ChatRepo());
  getIt.registerFactory<ChatCubit>(() => ChatCubit(getIt()));

  // Child Subject Details
  getIt.registerLazySingleton<ChildSubjectDetailsRepo>(
    () => ChildSubjectDetailsRepo(getIt()),
  );
  getIt.registerFactory<ChildSubjectDetailsCubit>(
    () => ChildSubjectDetailsCubit(getIt()),
  );
  getIt.registerFactory<ChildSubjectClassCubit>(
    () => ChildSubjectClassCubit(getIt()),
  );
  //-------------------Teacher---------------------------------/
  getIt.registerLazySingleton<RegisterTeacherRepo>(
    () => RegisterTeacherRepo(getIt()),
  );
  getIt.registerFactory<RegisterTeacherCubit>(
    () => RegisterTeacherCubit(getIt()),
  );

  // Library
  getIt.registerLazySingleton<TeacherCoursesMainRepo>(
    () => TeacherCoursesMainRepo(getIt()),
  );
  getIt.registerFactory<TeacherCoursesMainCubit>(
    () => TeacherCoursesMainCubit(getIt()),
  );
  getIt.registerFactory<CreateCourseCubit>(() => CreateCourseCubit(getIt()));
  getIt.registerFactory<EditCourseCubit>(() => EditCourseCubit(getIt()));

  // Student Courses
  getIt.registerLazySingleton<StudentCoursesRepo>(
    () => StudentCoursesRepo(getIt()),
  );
  getIt.registerFactory<StudentCoursesCubit>(
    () => StudentCoursesCubit(getIt()),
  );
  getIt.registerFactory<StudentAssignmentsCubit>(
    () => StudentAssignmentsCubit(getIt()),
  );

  // Homework
  getIt.registerLazySingleton<HomeworkRepo>(() => HomeworkRepo(getIt()));
  getIt.registerFactory<HomeworkCubit>(() => HomeworkCubit(getIt()));

  // Course Ranking
  getIt.registerLazySingleton<CourseRankingRepo>(
    () => CourseRankingRepo(getIt()),
  );
  getIt.registerFactory<CourseRankingCubit>(() => CourseRankingCubit(getIt()));

  getIt.registerLazySingleton<CourseStudentsRepo>(
    () => CourseStudentsRepo(getIt()),
  );
  getIt.registerFactory<CourseStudentsCubit>(() => CourseStudentsCubit(getIt()));

  // Posts
  getIt.registerLazySingleton<ChannelRepo>(() => ChannelRepo(getIt()));
  getIt.registerFactory<ChannelCubit>(() => ChannelCubit(getIt()));

  // Posts
  getIt.registerLazySingleton<CourseStudentDetailsRepo>(
    () => CourseStudentDetailsRepo(getIt()),
  );
  getIt.registerFactory<CourseStudentDetailsCubit>(
    () => CourseStudentDetailsCubit(getIt()),
  );

  // TeacherQuestions
  getIt.registerLazySingleton<TeacherQuestionsRepo>(
    () => TeacherQuestionsRepo(getIt()),
  );
  getIt.registerFactory<TeacherQuestionsCubit>(
    () => TeacherQuestionsCubit(getIt()),
  );

  // addQuestion
  getIt.registerFactory<AddQuestionCubit>(() => AddQuestionCubit(getIt()));



  // TeacherExams
  getIt.registerLazySingleton<ExamsRepo>(() => ExamsRepo(getIt()));
  getIt.registerFactory<ExamsCubit>(() => ExamsCubit(getIt()));
  getIt.registerFactory<AddExamCubit>(() => AddExamCubit(getIt()));
  getIt.registerFactory<QuizTrackerCubit>(() => QuizTrackerCubit(getIt()));
}

/// Background initialization for heavy async services
void initBackgroundServices() {
  Future.microtask(() async {
    // unawaited(getIt.getAsync<NetworkConnectivityService>());
    unawaited(getIt.getAsync<Dio>());
    unawaited(getIt.getAsync<ApiService>());
    //print('✅ Background services initialization started');
  });
}

Future<void> _handleFirstInstall() async {
  try {
    // Use a sentinel file to detect first run.
    // Unlike SharedPreferences and Keychain, files in the app's
    // documents directory ARE deleted when the app is uninstalled on iOS.
    final directory = await getApplicationDocumentsDirectory();
    final sentinelFile = File('${directory.path}/.installed');

    final isFirstRun = !sentinelFile.existsSync();
    debugPrint("the isFirstRun is $isFirstRun");

    if (isFirstRun) {
      // Clear secure storage (Keychain on iOS persists across uninstalls)
      await StorageUtilities.clear();

      // // Clear shared preferences (also persists on iOS across uninstalls)
       final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      // Create sentinel file to mark this install
      await sentinelFile.create(recursive: true);
    }
  } catch (e) {
    log('Failed to handle first install: $e');
  }
}
