import 'package:el_moasser_app/features/chat_bot/logic/chat_cubit.dart';
import 'package:el_moasser_app/features/chat_bot/ui/chat_screen.dart';
import 'package:el_moasser_app/features/deep_link/ui.dart';
import 'package:el_moasser_app/features/games_viewers/view2d.dart';
import 'package:el_moasser_app/features/teacher_exam/logic/add_exam/add_exams_cubit.dart';
import 'package:el_moasser_app/features/teacher_exam/ui/add_exam.dart';
import 'package:el_moasser_app/features/teacher_exam/ui/t_exam_details_screen.dart';
import 'package:el_moasser_app/features/teacher_exam/ui/widgets/edit_exam.dart';
import 'package:el_moasser_app/features/teacher_exam/ui/widgets/resend_exam.dart';
import 'package:el_moasser_app/features/teacher_questions/logic/add_question_cubit.dart';
import 'package:el_moasser_app/features/teacher_questions/ui/add_question.dart';
import 'package:el_moasser_app/features/teacher_questions/ui/all_questions_list.dart';
import 'package:el_moasser_app/features/teacher_questions/ui/rearrange_questions_list.dart';
import 'package:el_moasser_app/features/teacher_questions/ui/teacher_questions.dart';
import '../../features/assistant_teachers/logic/assistant_teachers_cubit.dart';
import '../../features/assistant_teachers/ui/screens/assistant_teachers_screen.dart';
import '../../features/games_viewers/view3d.dart';
import '../../features/grades/logic/grades_cubit.dart';
import '../constants/app_enums.dart';
import '../../features/login/data/models/login_response.dart';
import '../../features/quiz/data/models/quiz_submit_response_model.dart';
import '../../features/quiz/ui/quiz_end_screen.dart';
import '../../features/register_teacher/logic/register_teacher_cubit.dart';
import '../../features/register_teacher/ui/teacher_register_screen.dart';
import '../../features/settings/ui/edit_educational_info_screen.dart';
import '../../features/share_rate_item/ui/rate_item_screen.dart';
import '../../features/subjects/ui/t_subject_details_screen.dart';
import '../../features/teacher_course_details/logic/course_ranking_cubit.dart';
import '../../features/teacher_course_details/ui/screens/course_students_ranking.dart';
import '../../features/teacher_courses/logic/create_course/create_course_cubit.dart';
import '../../features/teacher_courses/ui/screens/add_course.dart';
import '../../features/teacher_homework/data/model/homework_model.dart';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/account_contact_settings/data/enums/flow_type.dart';
import '../../features/account_contact_settings/data/repos/account_contact_settings_repo.dart';
import '../../features/account_contact_settings/logic/account_contact_settings_cubit.dart';
import '../../features/account_contact_settings/ui/account_contact_otp_screen.dart';
import '../../features/account_contact_settings/ui/identifier_input_screen.dart';
import '../../features/account_contact_settings/ui/login_information_screen.dart';
import '../../features/account_contact_settings/ui/password_verify_screen.dart';
import '../../features/app_info/logic/app_info_cubit.dart';
import '../../features/app_info/ui/widgets/streaks_screen.dart';
import '../../features/avatar_system/logic/avatar_cubit.dart';
import '../../features/avatar_system/ui/avatar_creator.dart';
import '../../features/boarding/logic/onboarding_cubit.dart';
import '../../features/boarding/ui/onboarding_screen.dart';
import '../../features/boarding/ui/splash_screen.dart';
import '../../features/boarding/ui/widgets/offers_web_view.dart';
import '../../features/bookmarks/logic/bookmarks_cubit.dart';
import '../../features/bookmarks/ui/bookmarks_screen.dart';
import '../../features/child_subject_details/logic/child_subject_details_cubit.dart';
import '../../features/child_subject_details/ui/child_subject_details_screen.dart';
import '../../features/complete_account/logic/complete_account_cubit.dart';
import '../../features/complete_account/ui/complete_account_registration_information.dart';
import '../../features/complete_account/ui/complete_account_settings_information.dart';
import '../../features/complete_account/ui/complete_teacher_account_registration_information.dart';
import '../../features/complete_account/ui/t_complete_account_settings_information.dart';
import '../../features/contact_us/logic/contact_us_cubit.dart';
import '../../features/contact_us/ui/contact_us_screen.dart';
import '../../features/course_student_details/logic/course_student_details_cubit.dart';
import '../../features/course_student_details/ui/screens/course_student_details_screen.dart';
import '../../features/dictionary/logic/dictionary_cubit.dart';
import '../../features/dictionary/ui/dictionary_screen.dart';
// import '../../features/exams/data/model/exams_response.dart';
// import '../../features/exams/ui/exams_details_screen.dart';
import '../../features/forget_password/logic/forget_password_cubit.dart';
import '../../features/forget_password/ui/forget_password_screen.dart';
import '../../features/general_analytics/data/models/general_analytics_response.dart';
import '../../features/general_analytics/ui/general_analytics_screen.dart';
import '../../features/general_analytics/ui/subject_statistics_screen.dart';
import '../../features/landing/ui/landing_screen.dart';
import '../../features/lesson_contents/data/models/lesson_contents_response.dart';
import '../../features/lesson_contents/ui/lesson_content_screen.dart';
import '../../features/login/logic/login_cubit.dart';
import '../../features/login/ui/guest_login_screen.dart';
import '../../features/login/ui/login_screen.dart';
import '../../features/los_library/student/logic/los_library_cubit.dart';
import '../../features/los_library/student/ui/los_library_student_screen.dart';
import '../../features/notifications/ui/notification_screen.dart';
import '../../features/persons/ui/children/child_details.dart';
import '../../features/persons/ui/children/create_child_account.dart';
import '../../features/persons/ui/children/edit_child_screen.dart';
import '../../features/persons/ui/parents/parents_list_screen.dart';
import '../../features/profile/data/models/gamification_model.dart';
import '../../features/profile/ui/widgets/points_screen.dart';
import '../../features/profile/ui/widgets/ranking_screen.dart';
import '../../features/quiz/ui/quiz_landing_screen.dart' show QuizLandingScreen;
import '../../features/reels/ui/reel_details.dart';
import '../../features/register/logic/register_cubit.dart';
import '../../features/register/ui/parent_register_screen.dart';
import '../../features/register/ui/separate_child_account_screen.dart';
import '../../features/register/ui/student_register_screen.dart';
import '../../features/register/ui/terms_and_conditions_screen.dart';
import '../../features/settings/ui/change_password_screen.dart';
import '../../features/settings/ui/edit_personal_info_screen.dart';
import '../../features/settings/ui/settings_screen.dart';
import '../../features/subject_tree/data/models/subject_tree_response.dart';
import '../../features/subjects/data/model/subject_list_response.dart';
import '../../features/subjects/ui/subject_details_screen.dart';
import '../../features/teacher_course_details/ui/screens/teacher_course_details_screen.dart';
import '../../features/student_courses/data/models/student_course_model.dart';
import '../../features/student_courses/ui/screens/student_course_details_screen.dart';
import '../../features/student_courses/ui/screens/student_homework_details_screen.dart';
import '../../features/student_courses/logic/student_assignments_cubit.dart';
import '../../features/teacher_courses/data/models/teacher_courses.dart';
import '../../features/teacher_courses/logic/edit_course/edit_course_cubit.dart';
import '../../features/teacher_courses/logic/teacher_courses_main_cubit.dart';
import '../../features/teacher_courses/ui/screens/teacher_edit_course_screen.dart';
import '../../features/teacher_homework/logic/homework_cubit.dart';
import '../../features/teacher_homework/ui/t_homework_details_screen.dart';
import '../../features/teacher_homework/ui/teacher_assignments_screen.dart';
import '../../features/teacher_homework/ui/widgets/create_homework.dart';
import '../../features/teacher_homework/ui/widgets/edit_homework.dart';
import '../../features/teacher_exam/logic/exams_list/exams_cubit.dart';
import '../../features/teacher_exam/logic/quiz_tracker/quiz_tracker_cubit.dart';
import '../../features/teacher_exam/ui/teacher_quizzes_screen.dart';
import '../../features/teacher_homework/ui/widgets/resend_homework.dart';
import '../../features/teacher_questions/data/models/teacher_question_model.dart';
import '../../features/teacher_questions/logic/teacher_questions_cubit.dart';
import '../../features/technical_support_and_complaints/logic/technical_support_and_complaints_cubit.dart';
import '../../features/technical_support_and_complaints/ui/technical_support_and_complaints_screen.dart';
import '../../features/video_player/logic/video_player_cubit.dart';
import '../../features/video_player/ui/video_player_screen_better_player.dart';
import '../../features/vision_detector_views/barcode_scanner_view.dart';
import '../di/dependency_injection.dart';
import '../helpers/user_utilities.dart';
import '../models/subscribers_model.dart';
import '../models/success_screen_arguments.dart';
import '../theming/widgets/success_screen.dart';
import '../theming/widgets/temp_app_pdf_viewer.dart';
import '../theming/widgets/temp_app_url_viewer.dart';
import 'routes.dart';

import 'route_arguments.dart';

class AppRouter {
  /// Path segments that only carry the link to the code and are not part of it.
  ///
  /// `gps.com.eg` publishes its QR links as `/app/<code>`, while `gps-eg.org`
  /// uses a bare `/<code>`. Both must resolve to the same code.
  static const _deepLinkPrefixes = {'app'};

  /// A QR deep link carries one opaque code, either as a single segment
  /// (`https://gps-eg.org/dy00qCb6`) or behind a known prefix
  /// (`https://gps.com.eg/app/dy00qCb6`). Android and iOS strip the scheme and
  /// host before handing the route to Flutter, so what actually arrives here is
  /// `/dy00qCb6` or `/app/dy00qCb6` — the first being indistinguishable in
  /// shape from an in-app route name.
  ///
  /// Rather than guess, this is only consulted from the `default:` branch of
  /// [generateRoute]: anything the switch did not recognise as an app route and
  /// that looks like a link code is treated as a deep link. That keeps the
  /// switch itself the single source of truth for known routes.
  static String? _deepLinkCodeOf(String? routeName) {
    if (routeName == null || routeName.isEmpty) return null;

    final uri = Uri.tryParse(routeName);
    if (uri == null) return null;

    var segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
    if (segments.isEmpty) return null;

    // Drop a leading `/app` so both link shapes yield the same code. Only the
    // leading segment is stripped: a code that happens to read "app" further
    // along the path is still a code.
    while (segments.length > 1 && _deepLinkPrefixes.contains(segments.first.toLowerCase())) {
      segments = segments.sublist(1);
    }

    // More than one segment left means this is not a shape we publish, and
    // guessing at `.last` would turn a genuinely unknown route into a bogus
    // lookup rather than a "not found".
    if (segments.length != 1) return null;

    final code = segments.single;
    return code.isEmpty ? null : code;
  }

  Route generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    var routeName = settings.name;

    switch (routeName) {
      case Routes.splashScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<AppInfoCubit>(), child: SplashScreen()));

      case Routes.loginScreen:
        return _buildRoute(
          MultiBlocProvider(
            providers: [BlocProvider(create: (_) => getIt<LoginCubit>())],
            child: LoginScreen(),
          ),
        );

      case Routes.onBoarding:
        return _buildRoute(BlocProvider(create: (_) => getIt<OnboardingCubit>(), child: OnboardingScreen()));
      case Routes.offerWebView:
        final args = arguments as Map<String, dynamic>;
        final url = args['url'] as String;
        final title = args['title'] as String;
        return _buildRoute(OffersWebView(url: url, title: title));
      case Routes.notificationScreen:
        final args = settings.arguments;
        bool isCourse = false;
        String? courseId;
        if (args is Map<String, dynamic>) {
          isCourse = args['isCourse'] as bool? ?? false;
          courseId = args['courseId'] as String?;
        } else if (args is bool) {
          isCourse = args;
        }
        return _buildRoute(NotificationScreen(isCourse: isCourse, courseId: courseId));

      case Routes.landingScreen:
        final args = arguments as int?;
        return _buildRoute(LandingScreen(index: args));

      case Routes.technicalSupportAndComplaintsScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<TechnicalSupportAndComplaintsCubit>(), child: TechnicalSupportAndComplaintsScreen()));

      case Routes.loginAsGuest:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<LoginCubit>()),
              BlocProvider(create: (_) => getIt<RegisterCubit>()),
            ],
            child: GuestLoginScreen(),
          ),
        );
      case Routes.barcodeScannerView:
        final hintText = arguments as String?;
        return _buildRoute(BarcodeScannerView(hintText: hintText));
      case Routes.editPersonalInfoScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<RegisterCubit>(), child: const EditPersonalInfoScreen()));
      case Routes.editEducationalInfoScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<RegisterCubit>(), child: const EditEducationalInfoScreen()));

      case Routes.settingsScreen:
        return _buildRoute(SettingsScreen());

      case Routes.reelDetails:
        final args = arguments as int;
        return _buildRoute(ReelDetails(reelIndex: args));

      case Routes.lessonContentScreen:
       // if (arguments is Map<String, dynamic>) {
          arguments as Map<String, dynamic>;
          final lesson = arguments['lesson'] as SubjectsTreeData;
          final isFromProgress = arguments['isFromProgress'] as bool? ?? false;
         final isRTL = arguments['isRTL'] as bool? ?? false;
          return _buildRoute(LessonContentScreen(lesson: lesson, isFromProgress: isFromProgress ,isRTL: isRTL,));
       // }
        // final args = arguments as SubjectsTreeData;
        // return _buildRoute(LessonContentScreen(lesson: args));
      case Routes.changePasswordScreen:
        return _buildRoute(ChangePasswordScreen());

      case Routes.successScreen:
        final args = arguments as SuccessScreenArguments;
        return _buildRoute(SuccessScreen(arguments: args));

      case Routes.forgetPasswordScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<ForgetPasswordCubit>(), child: ForgetPasswordScreen()));

      case Routes.generalStatistics:
        return _buildRoute(GeneralAnalyticsScreen());
      case Routes.dictionaryScreen:
        arguments as Map<String,dynamic>;
        final args = arguments['learningObject'] as LearningObjectModel;
        //final isRTL = arguments['isRTL'] as bool;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<DictionaryCubit>(),
            child: DictionaryScreen(learningObject:args, ),
          ),
        );

      case Routes.studentRegisterScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<RegisterCubit>(), child: const RegisterScreen()));

      case Routes.childDetails:
        final args = arguments as UserDataModel;

        return _buildRoute(ChildDetails(childDetails: args));
      case Routes.parentRegisterScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<RegisterCubit>(), child: const ParentRegisterScreen()));

      case Routes.termsAndConditions:
        return _buildRoute(const TermsAndConditionsScreen());

      case Routes.streaksScreen:
        final args = arguments as StreaksModel?;
        return _buildRoute(StreaksScreen(streaks: args));

      case Routes.pointsScreen:
        return _buildRoute(PointsScreen());
      case Routes.rankingScreen:
        final args = arguments as RankingsModel?;
        return _buildRoute(RankingScreen(rankings: args));

      case Routes.contactUs:
        return _buildRoute(BlocProvider(create: (_) => getIt<ContactUsCubit>(), child: ContactUsScreen()));

      case Routes.completeAccountSettingsScreen:
        final isChild = arguments as bool? ?? false;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<CompleteAccountCubit>(),
            child: CompleteInformationSettingsScreen(isChild: isChild),
          ),
        );
      case Routes.bookmarksScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<BookmarksCubit>(), child: BookMarksScreen()));

      case Routes.subjectDetailsScreen:
        final args = arguments as SubjectModel;
        return _buildRoute(SubjectDetailsScreen(subject: args));

      case Routes.avatarCreatorScreen:
        //final args = arguments as String;
        return _buildRoute(BlocProvider(create: (_) => getIt<AvatarCubit>(), child: AvatarCreatorScreen()));
      case Routes.completeRegistrationInformation:
        final args = arguments as bool?;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<CompleteAccountCubit>(),
            child: CompletingRegistrationInformation(useInvitationCode: args),
          ),
        );

      case Routes.videoPlayerScreen:
        arguments as Map<String,dynamic>;
        final learningObject = arguments['learningObject'] as LearningObjectModel;
       // final isRTL = arguments['isRTL'] as bool;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<VideoPlayerCubit>(),
            //child: OverlayWidget(),
            child: VideoPlayerWithBetterPlayerPlus(video: learningObject,),
          ),
        );
      case Routes.pdfViewerScreen:
        arguments as Map<String,dynamic>;
        final learningObject = arguments['learningObject'] as LearningObjectModel;

        return _buildRoute(AppPdfViewer(pdfUrl: learningObject.mediaFile!, title: learningObject.name ?? 'PDF Viewer', isRotated: learningObject.orientation == 1,isRTL:learningObject.lang=='ar'));

      case Routes.urlViewerScreen:
        arguments as Map<String,dynamic>;

        final learningObject = arguments['learningObject'] as LearningObjectModel;

        return _buildRoute(TempAppUrlViewer(los: learningObject,));

      case Routes.subjectStatisticsScreen:
        final args = arguments as AnalyticsSubject;
        return _buildRoute(SubjectStatisticsScreen(subjectItem: args));
      case Routes.quizLandingScreen:
        final args = arguments as Map<String, dynamic>;
        final lo = args['lo'] as LearningObjectModel;
        // final quiz = args['quiz'] as QuizResponse;
        final isResultAfterAllQuiz = args['isResultAfterAllQuiz'] as bool;
        final teacherQuiz = args['teacherQuiz'] as bool?;
      //  final isRTL = args['isRTL'] as bool;

        return _buildRoute(
            QuizLandingScreen(
                isResultAfterAllQuiz: isResultAfterAllQuiz,
                learningObject: lo,
                teacherQuiz: teacherQuiz,
               // isRTL:isRTL
            )
        );

      case Routes.rateItemScreen:
        final args = arguments as LearningObjectModel;
        return _buildRoute(RateItemScreen(losModel: args));

      case Routes.quizEndScreen:
        //final args = arguments as QuizSubmitResponseModel;
        final args = arguments as Map<String, dynamic>;
        final lo = args['lo'] as LearningObjectModel;
        final quizResult = args['quizResult'] as QuizSubmitResponseModel;
        final isResultAfterAllQuiz = args['isResultAfterAllQuiz'] as bool;
        final teacherQuiz = args['teacherQuiz'] as bool? ?? false;
        return _buildRoute(QuizEndScreen(quizResult: quizResult, learningObject: lo, isResultAfterAllQuiz: isResultAfterAllQuiz, teacherQuiz: teacherQuiz));

      case Routes.parentsScreen:
        return _buildRoute(ParentsListScreen());

      // Entry point — called from settings screen with FlowType argument
      case Routes.accountContactPasswordScreen:
        final flowType = arguments as FlowType;
        return _buildRoute(
          BlocProvider(
            create: (_) => AccountContactSettingsCubit(getIt<AccountContactSettingsRepo>(), flowType: flowType),
            child: const PasswordVerifyScreen(),
          ),
        );

      case Routes.accountContactIdentifierScreen:
        if (arguments is FlowType) {
          // Entry point — verifyPhone flow
          return _buildRoute(
            BlocProvider(
              create: (_) => AccountContactSettingsCubit(getIt<AccountContactSettingsRepo>(), flowType: arguments),
              child: const IdentifierInputScreen(),
            ),
          );
        }
        // Continuation — coming from password screen with existing cubit
        return _buildRoute(BlocProvider.value(value: arguments as AccountContactSettingsCubit, child: const IdentifierInputScreen()));

      case Routes.accountContactOtpScreen:
        final cubit = arguments as AccountContactSettingsCubit;
        return _buildRoute(
          BlocProvider.value(
            value: cubit, // reuse the existing cubit — no new instance
            child: const AccountContactOtpScreen(),
          ),
        );
      case Routes.loginInformationScreen:
        return _buildRoute(LoginInformationScreen());
      case Routes.createChildAccountScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<RegisterCubit>(), child: const CreateChildAccount()));

      case Routes.chatScreen:
        final subject = arguments as SubjectModel;

        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<ChatCubit>(),
            child: ChatScreen(subject: subject),
          ),
        );
      case Routes.childSubjectDetailsScreen:
        final subject = arguments as AnalyticsSubject;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<ChildSubjectDetailsCubit>(),
            child: ChildSubjectDetailsScreen(subject: subject),
          ),
        );

      case Routes.editChildInfoScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<RegisterCubit>(), child: const EditChildInfoScreen()));

      case Routes.separateChildAccountScreen:
        final child = arguments as UserDataModel;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<RegisterCubit>(),
            child: SeparateChildAccountScreen(childDetails: child),
          ),
        );

      //-----------------teacher------------------
      case Routes.teacherRegisterScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<RegisterTeacherCubit>(), child: const TeacherRegisterScreen()));
      case Routes.teacherCompleteInformationSettingsScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<CompleteAccountCubit>(), child: TeacherCompleteInformationSettingsScreen()));
      case Routes.addCourse:
        return _buildRoute(BlocProvider(create: (_) => getIt<CreateCourseCubit>(), child: const AddCourseScreen()));

      case Routes.teacherEditCourseScreen:
        final course = arguments as TeacherCoursesModel;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<EditCourseCubit>(),
            child: TeacherEditCourseScreen(teacherCourse: course),
          ),
        );
      case Routes.teacherSubjectDetailsScreen:
        final args = arguments as SubjectModel;
        return _buildRoute(TeacherSubjectDetailsScreen(subject: args));
      case Routes.teacherAssignmentsScreen:
        return _buildRoute(
          BlocProvider(
            create: (context) => getIt<HomeworkCubit>(),
            child: const TeacherAssignmentsScreen(),
          ),
        );
      case Routes.teacherQuizzesScreen:
        return _buildRoute(
          BlocProvider(
            create: (context) => getIt<ExamsCubit>(),
            child: const TeacherQuizzesScreen(),
          ),
        );

      case Routes.teacherCourseDetailsScreen:
        final teacherCourse = arguments as TeacherCoursesModel;
        return _buildRoute(TeacherCourseDetailsScreen(teacherCourses: teacherCourse));

      case Routes.studentCourseDetailsScreen:
        final args = arguments as Map<String, dynamic>;
        final course = args['course'] as StudentCourseModel;
        final isArchived = args['isArchived'] as bool;
        return _buildRoute(StudentCourseDetailsScreen(course: course, isArchived: isArchived));

      case Routes.courseStudentsRanking:
        final courseId = arguments as String;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<CourseRankingCubit>(),
            child: CourseStudentsRanking(courseId: courseId),
          ),
        );

      case Routes.studentCourseRanking:
        final courseId = arguments as String;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<CourseRankingCubit>(),
            child: CourseStudentsRanking(courseId: courseId, isStudent: true),
          ),
        );

      case Routes.courseStudentDetailsScreen:
        final args = arguments as Map<String, dynamic>;
        final subscriber = args['subscriber'] as SubscriberModel;
        final course = args['course'] as TeacherCoursesModel;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<CourseStudentDetailsCubit>(),
            child: CourseStudentDetailsScreen(subscriber: subscriber, course: course),
          ),
        );

      case Routes.createHomework:
        final initialCourse = arguments as TeacherCoursesModel?;
        return _buildRoute(BlocProvider(create: (_) => getIt<HomeworkCubit>(), child: CreateHomework(initialCourse: initialCourse)));

      case Routes.editHomework:
        final args = arguments as EditHomeworkArgs;
        return _buildRoute(BlocProvider(create: (_) => getIt<HomeworkCubit>(), child: EditHomework(homeworkDetails: args.homeworkDetails, editAllCourses: args.editAllCourses, initialCourses: args.initialCourses)));

      case Routes.tHomeworkDetailsScreen:
        final homework = arguments as HomeworkItemModel;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<HomeworkCubit>(),
            child: THomeworkDetailsScreen(homework: homework),
          ),
        );

      case Routes.studentHomeworkDetailsScreen:
        final homework = arguments as HomeworkItemModel;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<StudentAssignmentsCubit>(),
            child: StudentHomeworkDetailsScreen(homework: homework),
          ),
        );

      case Routes.resendHomework:
        final args = arguments as ResendHomeworkArgs;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<HomeworkCubit>(),
            child: ResendHomework(homeworkDetails: args.homeworkDetails, initialCourses: args.initialCourses),
          ),
        );

      case Routes.teacherCompleteInformationRegisterScreen:
        return _buildRoute(BlocProvider(create: (_) => getIt<CompleteAccountCubit>(), child: CompletingTeacherRegistrationInformation()));

      case Routes.teacherQuestions:
        return _buildRoute(BlocProvider(create: (_) => getIt<TeacherQuestionsCubit>(), child: TeacherQuestions()));

      case Routes.addQuestion:
        final question = arguments is TeacherQuestionModel ? arguments as TeacherQuestionModel? : null;
        return _buildRoute(
            MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (_) => getIt<AddQuestionCubit>(),
                ),
                BlocProvider(
                  create: (_) => getIt<TeacherQuestionsCubit>(),
                )
              ],
                child: AddQuestion(question: question)
            ));

        case Routes.addExam:
          // Null when opened from the global exams list, which has no course.
          final args = arguments as TeacherCoursesModel?;
        return _buildRoute(
            MultiBlocProvider(
                providers: [
                  BlocProvider(create: (_) => getIt<AddExamCubit>(),  ),

                ],
                child: AddExam(course: args,))

        );

      case Routes.tExamDetailsScreen:
        final args = arguments as ExamDetailsArgs;
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => getIt<QuizTrackerCubit>()
                  ..getQuizTracker(args.exam.courseQuizId ?? args.exam.id ?? ''),
              ),
              BlocProvider(
                create: (_) => getIt<ExamsCubit>(),
              ),
            ],
            child: TExamDetailsScreen(exam: args.exam, course: args.course, isArchived: args.isArchived),
          ),
        );

      case Routes.editExam:
        final args = arguments as EditExamArgs;
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<ExamsCubit>()),
              BlocProvider(create: (_) => getIt<AddExamCubit>()),
            ],
            child: EditExam(exam: args.exam, course: args.course),
          ),
        );

      case Routes.resendExam:
        final args = arguments as ResendExamArgs;
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => getIt<ExamsCubit>()),
              BlocProvider(create: (_) => getIt<TeacherCoursesMainCubit>()),
            ],
            child: ResendExam(exam: args.exam),
          ),
        );
      case Routes.losLibrary:
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (_) => getIt<LosLibraryCubit>()..fetchLearningObjects(),
              ),
              if (UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.teacher.name)
                BlocProvider(
                  create: (_) => getIt<GradesCubit>()..getTeacherGrades(),
                ),
            ],
            child: const LosLibraryStudentScreen(),
          ),
        );

        case Routes.allQuestionsList:
          final args = arguments as Map<String, dynamic>;
          final subjectId = args['subjectId'] as String;
          final treeIds = args['treeIds'] as List<String>;
          final randomSorting = args['randomSorting'] as bool;
          final preselectedGps = (args['preselectedGps'] as List?)?.cast<TeacherQuestionModel>() ?? [];
          final preselectedTeacher = (args['preselectedTeacher'] as List?)?.cast<TeacherQuestionModel>() ?? [];
        return _buildRoute(BlocProvider(
          create: (_) => getIt<TeacherQuestionsCubit>()
            ..seedGpsSelection(preselectedGps)
            ..seedTeacherSelection(preselectedTeacher),
          child: AllQuestionsList(subjectId: subjectId, treesIds: treeIds,randomSorting:randomSorting ,),
        ));
      case Routes.viewer2dGames:
        arguments as Map<String,dynamic>;
        final args = arguments['learningObject'] as LearningObjectModel;
      //  final isRTL = arguments['isRTL'] as bool;
        return _buildRoute(Viewer2DGames(lo:args ,isRotated: args.orientation == 1,));
      case Routes.viewer3dGames:
        arguments as Map<String,dynamic>;
        final args = arguments['learningObject'] as LearningObjectModel;
        return _buildRoute(Viewer3DGames(lo: args,isRotated: args.orientation == 1,));

      case Routes.rearrangeQuestionsList:
        final cubit = arguments as TeacherQuestionsCubit;
        return _buildRoute(
            BlocProvider.value(
                value: cubit,
                child: RearrangeQuestionsList()
            )
        );

      case Routes.assistantTeachersScreen:
        final courseId = arguments as String;
        return _buildRoute(
          BlocProvider(
            create: (_) => getIt<AssistantTeachersCubit>(),
            child: AssistantTeachersScreen(courseId: courseId),
          ),
        );

      default:
        // Unrecognised route names reaching the router come from the platform
        // opening an app link: `/dy00qCb6` for `https://gps-eg.org/dy00qCb6`,
        // or `/app/dy00qCb6` for `https://gps.com.eg/app/dy00qCb6`.
        final deepLinkCode = _deepLinkCodeOf(routeName);
        if (deepLinkCode != null) {
          return _buildRoute(DeepLink(route: deepLinkCode));
        }
        return _buildRoute(Scaffold(body: Center(child: Text("${settings.name} not found"))));
    }
  }

  // this function act as native navigation for android and ios
  Route _buildRoute(Widget page, {bool useCupertino = false}) {
    if (useCupertino || TargetPlatform.iOS == defaultTargetPlatform) {
      return CupertinoPageRoute(builder: (_) => page);
    } else {
      return MaterialPageRoute(builder: (_) => page);
    }
  }
}
