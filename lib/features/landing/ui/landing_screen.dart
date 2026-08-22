import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/features/landing/ui/widgets/select_qr_code_type_box.dart';
import 'package:el_moasser_app/core/theming/widgets/login_bottom_sheet.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/storage_utilities.dart';
import 'package:el_moasser_app/core/routing/routes.dart';
import 'package:el_moasser_app/core/di/dependency_injection.dart';
import 'package:el_moasser_app/features/landing/logic/landing_cubit.dart';
import 'package:el_moasser_app/features/landing/logic/landing_state.dart';
import 'package:el_moasser_app/features/notifications/logic/notification_cubit.dart';

import 'package:el_moasser_app/features/profile/logic/profile_cubit.dart';
import 'package:el_moasser_app/features/profile/logic/profile_state.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';

import '../../../core/constants/string_constants.dart';
import '../../../core/helpers/font_helper.dart';
import '../../../core/helpers/user_utilities.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/managers/font_size_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/subtitle_text.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../../home/ui/parents_home/parents_home_screen.dart';
import '../../home/ui/student_home/home_screen.dart';
import '../../home/ui/teacher_home/teacher_home_screen.dart';
import '../../library/ui/parent_library/parent_library_screen.dart';
import '../../library/ui/student_library/library_screen.dart';
import '../../library/ui/teacher_library/teacher_library_screen.dart';
import '../../los_library/student/logic/los_library_cubit.dart';
import '../../los_library/student/ui/los_library_student_screen.dart';
import '../../grades/logic/grades_cubit.dart';
import '../../notifications/logic/notification_state.dart';
import '../../notifications/ui/notification_screen.dart';
import '../../profile/ui/general_profile.dart';
import '../../reels/logic/reels_cubit.dart';
import '../../slider/presentation/logic/slider_cubit.dart';
import '../../student_courses/logic/student_courses_cubit.dart';
import '../../subjects/logic/subject_cubit.dart';
import '../../teacher_courses/logic/teacher_courses_main_cubit.dart';
import '../../teacher_courses/ui/screens/teacher_courses_main_screen.dart';
import '../../student_courses/ui/screens/student_courses_screen.dart';
import '../../../core/services/network_retry_service.dart';
import '../logic/user_role.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key, this.index});

  final int? index;

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  late final LandingCubit _landingCubit;
  bool _streakShowingTriggered = false;
  StreamSubscription<void>? _connectivitySub;

  @override
  void initState() {
    super.initState();
    _landingCubit = context.read<LandingCubit>();
    _landingCubit.initRole();
    _landingCubit.changeIndexAtStart(widget.index ?? 0);

    if (UserUtilities().isAuthenticated) {
      context.read<NotificationCubit>().getGeneralInformation();
      _checkDailyStreak();
    }

    // Auto-retry: reload the active tab's data when internet is restored.
    _connectivitySub = NetworkRetryService.instance.onConnectivityRestored
        .listen((_) => _onConnectivityRestored());
  }

  @override
  void dispose() {
    _connectivitySub?.cancel();
    super.dispose();
  }

  /// Called automatically when the device transitions from offline → online.
  /// Re-triggers data loading for the currently visible tab so the user
  /// doesn't have to pull-to-refresh manually.
  void _onConnectivityRestored() {
    if (!mounted) return;

    final role = _landingCubit.role;
    final activeTab = role.tabs[_landingCubit.currentIndex];

    switch (activeTab) {
      case AppTab.home:
        // Reload the data the home screen displays.
        if (UserUtilities().isAuthenticated) {
          context.read<NotificationCubit>().getGeneralInformation();
        }
        context.read<ReelsCubit>().getReels();
        context.read<SliderCubit>().getPublicSliders();
        final subjectCubit = context.read<SubjectCubit>();
        subjectCubit.getHomeSubjectsList(termKey: subjectCubit.selectedTerm);
        break;

      case AppTab.myClasses:
        if (role is TeacherRole) {
          context.read<TeacherCoursesMainCubit>().getTeacherCourses();
        } else {
          context.read<StudentCoursesCubit>().getCourses();
        }
        break;

      case AppTab.library:
        // The library screens handle their own data loading when built.
        // Trigger a rebuild so they re-fetch.
        _landingCubit.changeIndex(_landingCubit.currentIndex);
        break;

      case AppTab.notifications:
        context.read<NotificationCubit>().getGeneralInformation();
        break;

      default:
        break;
    }
  }

  void _checkDailyStreak() async {
    if (_landingCubit.role is! StudentRole) return;
    final userId = UserUtilities().userDataForActiveAccount?.id;
    if (userId == null) return;

    final today = DateTime.now().toIso8601String().substring(0, 10);
    final lastDate = await StorageUtilities.getString(
      'last_streak_shown_date_$userId',
    );

    if (lastDate != today) {
      _streakShowingTriggered = true;
      if (mounted) {
        context.read<ProfileCubit>().refreshAll(callProfile: false);
      }
    }
  }

  Widget _buildBody(AppTab tab, UserRole role) {
    switch (tab) {
      case AppTab.home:
        if (role is ParentRole) return const ParentsHomeScreen();
        if (role is TeacherRole) return const TeacherHomeScreen();
        return const HomeScreen();
      case AppTab.library:
        if (role is ParentRole) return const ParentLibraryScreen();
        if (role is TeacherRole) return const TeacherLibraryScreen();
        return const LibraryScreen();
      case AppTab.notifications:
        return NotificationScreen(
          onBackToHome: () => _landingCubit.changeIndex(0),
        );
      case AppTab.menu:
        return const GeneralProfile();
      case AppTab.myClasses:
        if (role is TeacherRole) return const TeacherCoursesMainScreen();
        return const StudentCoursesScreen();
      case AppTab.analytics:
        return const Placeholder(); // coming soon
      case AppTab.empty:
        if (role is StudentRole || role is GuestRole || role is TeacherRole) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => getIt<LosLibraryCubit>()..fetchLearningObjects(),
              ),
              if (role is TeacherRole)
                BlocProvider(
                  create: (context) => getIt<GradesCubit>()..getTeacherGrades(),
                ),
            ],
            child: const LosLibraryStudentScreen(),
          );
        }
        return const Placeholder();
    }
  }

  List<BottomNavigationBarItem> _buildNavItems(List<NavItemData> itemsData) {
    return itemsData.map((data) {
      if (data.isEmpty) {
        return const BottomNavigationBarItem(icon: SizedBox(), label: '');
      }

      Widget iconWidget = SvgPicture.asset(data.iconInactive!, width: 24);

      Widget activeIconWidget;
      if (data.lottieActive != null) {
        activeIconWidget = Transform.scale(
          scale: 1.33, // Offsets internal padding (32x32 canvas vs 24x24 visual icon)
          child: Lottie.asset(
            data.lottieActive!,
            width: 24,
            height: 24,
            repeat: false,
          ),
        );
      } else {
        activeIconWidget = SvgPicture.asset(
          data.iconActive!,
          width: 24,
          colorFilter: ColorFilter.mode(
            context.read<LandingCubit>().role is TeacherRole
                ? aiColor
                : mainBlueColor,
            BlendMode.srcIn,
          ),
        );
      }

      if (data.hasNotificationBadge) {
        iconWidget = _buildNotificationBadge(iconWidget);
        activeIconWidget = _buildNotificationBadge(activeIconWidget);
      }

      if (data.hasCoursesBadge) {
        iconWidget = _buildCoursesBadge(iconWidget);
        activeIconWidget = _buildCoursesBadge(activeIconWidget);
      }

      return BottomNavigationBarItem(
        icon: iconWidget,
        activeIcon: activeIconWidget,
        label: data.labelKey!.tr(context: context),

      );
    }).toList();
  }

  Widget _buildNotificationBadge(Widget baseIcon) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        baseIcon,
        BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            final count = context.read<NotificationCubit>().notificationCount;
            if (count == 0) return const SizedBox.shrink();
            return PositionedDirectional(
              top: -9,
              start: -9,
              child: Container(
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(minWidth: 22, minHeight: 22),
                child: TitleText(
                  text: count > 99 ? '99+' : count.toString(),
                  align: TextAlign.center,
                  fontSize: count < 10 ? 15 : 11,
                  color: whiteColor,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildCoursesBadge(Widget baseIcon) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        baseIcon,
        BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            final count = context
                .read<NotificationCubit>()
                .coursesNotificationCount;
            if (count == 0) return const SizedBox.shrink();
            return PositionedDirectional(
              top: -9,
              start: -9,
              child: Container(
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(minWidth: 22, minHeight: 22),
                child: TitleText(
                  text: count > 99 ? '99+' : count.toString(),
                  align: TextAlign.center,
                  fontSize: count < 10 ? 15 : 11,
                  color: whiteColor,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<ProfileCubit, ProfileState>(
          listener: (context, state) {
            if (_streakShowingTriggered) {
              state.whenOrNull(
                idle: (userData, gamification) {
                  if (gamification != null) {
                    _streakShowingTriggered = false;
                    final userId = UserUtilities().userDataForActiveAccount?.id;
                    final today = DateTime.now().toIso8601String().substring(
                      0,
                      10,
                    );
                    StorageUtilities.setString(
                      'last_streak_shown_date_$userId',
                      today,
                    );
                    Future.delayed(const Duration(milliseconds: 800), () {
                      if (!context.mounted) return;
                      context.pushNamed(
                        Routes.streaksScreen,
                        arguments: gamification.streaks,
                      );
                    });
                  }
                },
                error: (message, errorCode) {
                  _streakShowingTriggered = false;
                },
              );
            }
          },
        ),
      ],
      child: BlocBuilder<LandingCubit, LandingState>(
        builder: (context, state) {
          final role = _landingCubit.role;
          final currentLocale = context.locale;

          return PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) async {
              if (didPop) return;

              if (_landingCubit.currentIndex == 0) {
                final shouldPop = await _showExitDialog(context);
                if (shouldPop == true && context.mounted) {
                  SystemNavigator.pop();
                }
              } else {
                _landingCubit.changeIndex(0);
              }
            },
            child: Scaffold(
              key: ValueKey(currentLocale.languageCode),
              body: _buildBody(role.tabs[_landingCubit.currentIndex], role),
              bottomNavigationBar: Container(
                padding: EdgeInsets.symmetric(horizontal: edge),
                decoration: BoxDecoration(
                  color: whiteColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(13),
                      blurRadius: 8,
                      offset: const Offset(0, -4),
                    ),
                  ],
                ),
                child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Sized from the real constraints rather than ScreenUtil's
                      // cached screen width. `width.w` resolves to the screen
                      // width, which lags a frame behind the actual constraints
                      // across an orientation change — so the bar asked for a
                      // landscape width inside a portrait container and
                      // overflowed. Flexible also clamps the tablet fraction if
                      // it ever exceeds what is actually available.
                      Flexible(
                        child: SizedBox(
                          width: DeviceUtilities().isTablet(context)
                              ? width.w * 0.65
                              : double.infinity,
                          child: BottomNavigationBar(
                          elevation: 0,
                          currentIndex: _landingCubit.currentIndex,
                          onTap: _landingCubit.changeIndex,
                          selectedItemColor: role is TeacherRole
                              ? aiColor
                              : mainBlueColor,
                          unselectedItemColor: blue200,
                          type: BottomNavigationBarType.fixed,
                          iconSize: 24.r,

                          selectedLabelStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: FontHelper.resolve(context, text12),
                            fontFamily: fontName,
                          ),
                          unselectedLabelStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: FontHelper.resolve(context, text12),
                            fontFamily: fontName,
                          ),
                          items: _buildNavItems(role.navItemsData),
                          ),
                        ),
                      )
                    ],
              ),
              ),
              floatingActionButton: role.showFab ? _buildFab(context) : null,
              
              floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            ),
          );
        },
      ),
    );
  }

  Future<bool?> _showExitDialog(BuildContext context) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PressScale(
              onTap: () => Navigator.of(context).pop(),
              child: SvgPicture.asset(
                Assets.svgsCloseIcon,
                height: 18,
                width: 18,
              ),
            ),
            SizedBox(height: edge * 0.8),
            TitleText(
              text: "exit_app".tr(),
              align: TextAlign.start,
              fontSize: 24,
              color: mainRedColor,
            ),
          ],
        ),
        content: SubTitleText(
          text: "exit_app_message".tr(),
          align: TextAlign.start,
          color: blue800,
        ),
        actions: [
          Row(
            children: [
              Expanded(
                child: GoButton(
                  fun: () => Navigator.of(context).pop(false),
                  titleKey: "cancel".tr(),
                  btColor: secBlueColor,
                  textColor: mainBlueColor,
                ),
              ),
              SizedBox(width: edge * 0.5),
              Expanded(
                child: GoButton(
                  fun: () => Navigator.of(context).pop(true),
                  titleKey: "exit".tr(),
                  btColor: mainRedColor,
                  textColor: whiteColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget? _buildFab(BuildContext context) {
    if (MediaQuery.of(context).viewInsets.bottom > 0) return null;

    final isParent = _landingCubit.role is ParentRole;
    final isTeacher = _landingCubit.role is TeacherRole;
    final activeFabColor = isTeacher ? aiColor : mainBlueColor;
    final inactiveFabColor = isTeacher ? aiColor.withValues(alpha: 0.25) : secBlueColor;

    return Container(
      margin: EdgeInsets.only(top: DeviceUtilities().isTablet(context) ? 5 : 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 60.r,
            height: 60.r,
            child: FloatingActionButton(
              backgroundColor: _landingCubit.currentIndex == 2 ? activeFabColor : inactiveFabColor,
              elevation: 0,
              onPressed: () {
                if (isParent) {
                  _handleFabTap(context);
                } else {
                  context.read<LandingCubit>().changeIndex(2);
                }
              },
              child: isParent 
                  ? SvgPicture.asset(
                      Assets.svgsScan,
                      colorFilter: ColorFilter.mode(
                        _landingCubit.currentIndex == 2 ? whiteColor : mainBlueColor,
                        BlendMode.srcIn,
                      ),
                    )
                  : Lottie.asset(Assets.lottieTeacherFab),
            ),
          ),
          SizedBox(height: 4.h),
          if (!isParent)
            TitleText(
              text: "items_library".tr(),
              fontSize: 12,
              color: _landingCubit.currentIndex == 2 ? activeFabColor : blue300,
              fontWeight: FontWeight.w700,
            ),
        ],
      ),
    );
  }

  void _handleFabTap(BuildContext context) {
    if (UserUtilities().isAuthenticated) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        isDismissible: true,
        backgroundColor: Colors.transparent,
        builder: (_) => FractionallySizedBox(
          heightFactor: 0.3,
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: SelectQrCodeTypeBox(),
          ),
        ),
      );
    } else {
      loginBottomSheet(context);
    }
  }
}
