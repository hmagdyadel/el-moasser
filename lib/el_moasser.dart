import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/persons/logic/persons_cubit.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
//import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/constants/string_constants.dart';
import 'core/di/dependency_injection.dart';
import 'core/helpers/user_utilities.dart';
import 'core/routing/app_router.dart';
import 'core/routing/routes.dart';
import 'core/services/navigation_service.dart';
import 'core/theming/managers/color_manager.dart';
import 'core/theming/widgets/network_wrapper.dart';
import 'core/theming/widgets/unsafe_device.dart';
import 'features/bookmarks/logic/bookmarks_cubit.dart';
import 'features/claim_points/logic/claim_points_cubit.dart';
import 'features/directorates/logic/directorates_cubit.dart';
import 'features/divisions/logic/divisions_cubit.dart';
import 'features/education_type/logic/education_type_cubit.dart';
import 'features/fraction_progress/logic/progress_cubit.dart';
import 'features/general_analytics/logic/general_analytics_cubit.dart';
import 'features/governorates/logic/governorates_cubit.dart';
import 'features/grades/logic/grades_cubit.dart';
import 'features/landing/logic/landing_cubit.dart';
import 'features/lesson_contents/logic/lesson_contents_cubit.dart';
import 'features/library/logic/library_cubit.dart';
import 'features/login/logic/login_cubit.dart';
import 'features/notifications/logic/notification_cubit.dart';
import 'features/profile/logic/profile_cubit.dart';
import 'features/quiz/logic/quiz_cubit.dart';
import 'features/reels/logic/reels_cubit.dart';
import 'features/schools/logic/schools_cubit.dart';
//import 'features/settings/logic/settings_cubit.dart';
import 'features/settings/logic/settings_cubit.dart';
import 'features/share_rate_item/logic/share_rate_item_cubit.dart';
import 'features/slider/presentation/logic/slider_cubit.dart';
import 'features/study_plan/logic/study_plan_cubit.dart';
import 'features/subject_statistics/logic/subject_statistics_cubit.dart';
import 'features/subject_tree/logic/subject_tree_cubit.dart';
import 'features/subjects/logic/scan_subject_cubit.dart';
import 'features/subjects/logic/subject_cubit.dart';
import 'features/systems/logic/systems_cubit.dart';
import 'features/student_courses/logic/student_courses_cubit.dart';
import 'features/teacher_channel/logic/channel_cubit.dart';
import 'features/teacher_courses/logic/teacher_courses_main_cubit.dart';
import 'features/weekly_competition/logic/competition_cubit.dart';
import 'features/complete_account/logic/teacher_subjects_cubit.dart';
import 'flavors/flavor_config.dart';

class ElMoasser extends StatelessWidget {
  final AppRouter appRouter;
  final bool insecureDevice;

  const ElMoasser({
    super.key,
    required this.appRouter,
    required this.insecureDevice,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => getIt<EducationTypeCubit>()),
        BlocProvider(create: (_) => getIt<GradesCubit>()),
        BlocProvider(create: (_) => getIt<CompletionProgressCubit>()),
        BlocProvider(create: (_) => getIt<LoginCubit>()),
        BlocProvider(create: (_) => getIt<GovernoratesCubit>()),
        BlocProvider(create: (_) => getIt<DirectoratesCubit>()),
        BlocProvider(create: (_) => getIt<SchoolsCubit>()),
        BlocProvider(create: (_) => getIt<NotificationCubit>()),
        //BlocProvider(create: (_) => getIt<SettingsCubit>()),
        BlocProvider(create: (_) => getIt<SubjectCubit>()),
        BlocProvider(create: (_) => getIt<ScanSubjectCubit>()),
        BlocProvider(create: (_) => getIt<SubjectTreeCubit>()),
        BlocProvider(create: (_) => getIt<LessonContentsCubit>()),
        BlocProvider(create: (_) => getIt<ChannelCubit>()),
        BlocProvider(create: (_) => getIt<LandingCubit>()),
        //BlocProvider(create: (_) => getIt<ExamsCubit>()),
        BlocProvider(create: (_) => getIt<SliderCubit>()),
        BlocProvider(create: (_) => getIt<PersonsCubit>()),
        BlocProvider(create: (_) => getIt<BookmarksCubit>()),
        BlocProvider(create: (_) => getIt<ProfileCubit>()),
        BlocProvider(create: (_) => getIt<QuizCubit>()),
        BlocProvider(create: (_) => getIt<SystemsCubit>()),
        BlocProvider(create: (_) => getIt<DivisionsCubit>()),
        BlocProvider(create: (_) => getIt<ReelsCubit>()),
        BlocProvider(create: (_) => getIt<StudyPlanCubit>()),
        BlocProvider(create: (_) => getIt<SubjectStatisticsCubit>()),
        BlocProvider(create: (_) => getIt<ClaimPointsCubit>()),
        BlocProvider(create: (_) => getIt<LibraryCubit>()),
        BlocProvider(create: (_) => getIt<GeneralAnalyticsCubit>()),
        BlocProvider(create: (_) => getIt<ShareRateItemCubit>()),
        BlocProvider(create: (_) => getIt<SettingsCubit>()),
        BlocProvider(create: (_) => getIt<CompetitionCubit>()),
        BlocProvider(create: (_) => getIt<TeacherCoursesMainCubit>()),
        BlocProvider(create: (_) => getIt<TeacherSubjectsCubit>()),
        BlocProvider(create: (_) => getIt<StudentCoursesCubit>()),
      ],
      child: Builder(
        builder: (context) {
          // Dates and times are formatted through intl, which has its own idea
          // of the current locale: without this it falls back to the device's,
          // so an app set to English rendered Arabic month names and ٠١٢ digits
          // on an Arabic phone, and the reverse on an English one. Set here
          // rather than at startup because it has to follow setLocale, and this
          // builder depends on context.locale so it re-runs on every change.
          Intl.defaultLocale = context.locale.languageCode;

          final fixedMedia = MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.noScaling);
          if (insecureDevice && !FlavorConfig.isDev()) {
            return MediaQuery(
              data: fixedMedia,
              child: ScreenUtilInit(
                designSize: const Size(390, 844),
                minTextAdapt: true,
                useInheritedMediaQuery: true,
                child: MaterialApp(
                  localizationsDelegates: [
                    ...context.localizationDelegates,
                    //quill.FlutterQuillLocalizations.delegate,
                  ],
                  supportedLocales: context.supportedLocales,

                  locale: context.locale,
                  themeAnimationCurve: Curves.fastOutSlowIn,
                  themeAnimationDuration: const Duration(milliseconds: 400),
                  navigatorKey: NavigationService.navigatorKey,
                  navigatorObservers: [NavigationService.routeObserver],
                  debugShowCheckedModeBanner: false,
                  title: appName,
                  home: const UnsafeDevice(),
                ),
              ),
            );
          }
          return MediaQuery(
            data: fixedMedia,
            child: ScreenUtilInit(
              designSize: const Size(390, 844),
              minTextAdapt: true,
              useInheritedMediaQuery: true,
              builder: (context, child) {
                // Role-based colours are resolved at build time, so the app's
                // ThemeData has to be rebuilt whenever the active account (and
                // with it the role) changes, or when the auth screens pin the
                // palette to the student role. Without this the theme keeps
                // whatever role was active when the app first built.
                return ListenableBuilder(
                  listenable: Listenable.merge([
                    UserUtilities().activeAccountNotifier,
                    studentPaletteOverride,
                  ]),
                  builder: (context, _) => MaterialApp(
                  localizationsDelegates: [
                    ...context.localizationDelegates,
                 //   quill.FlutterQuillLocalizations.delegate,
                  ],
                  supportedLocales: context.supportedLocales,
                  locale: context.locale,
                  themeAnimationCurve: Curves.fastOutSlowIn,
                  themeAnimationDuration: const Duration(milliseconds: 400),
                  navigatorKey: NavigationService.navigatorKey,
                  navigatorObservers: [NavigationService.routeObserver],
                  debugShowCheckedModeBanner: false,
                  title: appName,
                  theme: ThemeData(
                    fontFamily: fontName,
                    colorScheme: ColorScheme(
                      surface: whiteColor,
                      onSurface: blue500,
                      error: Colors.yellow,
                      brightness: Brightness.light,
                      onError: Colors.yellow,
                      onPrimary: mainBlueColor,
                      onSecondary: Colors.yellow,
                      primary: blue600,
                      secondary: Colors.yellowAccent,
                      surfaceTint: Colors.transparent,
                      onPrimaryContainer: Colors.black,
                      onSecondaryContainer: Colors.black,
                    ),
                    datePickerTheme: DatePickerThemeData(
                      dayBackgroundColor: WidgetStateProperty.resolveWith((
                        states,
                      ) {
                        if (states.contains(WidgetState.selected)) {
                          return mainBlueColor;
                        }
                        return null;
                      }),

                      dayForegroundColor: WidgetStateProperty.resolveWith((
                        states,
                      ) {
                        if (states.contains(WidgetState.selected)) {
                          return whiteColor;
                        }
                        return null;
                      }),
                    ),
                  ),
                  onGenerateRoute: appRouter.generateRoute,
                  // A cold start from a deep link hands us the launch URL here.
                  // Splash always sits at the bottom of the stack so back from a
                  // deep linked screen behaves like a normal launch.
                  onGenerateInitialRoutes: (initialRoute) => [
                    appRouter.generateRoute(
                      const RouteSettings(name: Routes.splashScreen),
                    ),
                    if (initialRoute != "/" &&
                        initialRoute != Routes.splashScreen)
                      appRouter.generateRoute(
                        RouteSettings(name: initialRoute),
                      ),
                  ],
                  builder: (context, widget) {
                    return MediaQuery(
                      data: MediaQuery.of(
                        context,
                      ).copyWith(textScaler: TextScaler.noScaling),
                      child: NetworkAwareBuilder(myChild: widget!),
                    );
                    //   BlocBuilder<LocalizationCubit, LocalizationState>(
                    //   builder: (context, state) {
                    //     return KeyedSubtree(
                    //       key: ValueKey(state.locale.languageCode),
                    //       child: NetworkAwareBuilder(myChild: widget!),
                    //     );
                    //   },
                    // );
                  },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
