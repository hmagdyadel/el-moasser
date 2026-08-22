import 'package:el_moasser_app/generated/assets.dart';

enum AppTab { home, library, myClasses, notifications, analytics, menu, empty }

class NavItemData {
  final String? iconActive;
  final String? iconInactive;
  final String? lottieActive;
  final String? labelKey;
  final bool isEmpty;
  final bool hasNotificationBadge;
  final bool hasCoursesBadge;

  const NavItemData({
    this.iconActive,
    this.iconInactive,
    this.lottieActive,
    this.labelKey,
    this.isEmpty = false,
    this.hasNotificationBadge = false,
    this.hasCoursesBadge = false,
  });

  const NavItemData.empty()
      : isEmpty = true,
        iconActive = null,
        iconInactive = null,
        lottieActive = null,
        labelKey = null,
        hasNotificationBadge = false,
        hasCoursesBadge = false;
}

// ─────────────────────────────────────────────
// Sealed class
// ─────────────────────────────────────────────
sealed class UserRole {
  List<AppTab> get tabs;
  List<NavItemData> get navItemsData;
  bool get showFab;
}

// ─────────────────────────────────────────────
// Student
// ─────────────────────────────────────────────
class StudentRole extends UserRole {
  @override
  List<AppTab> get tabs => [
        AppTab.home,
        AppTab.library,
        AppTab.empty,
        AppTab.myClasses, // my classes — coming soon
        AppTab.menu,
      ];

  @override
  List<NavItemData> get navItemsData => [
        const NavItemData(
          iconActive: Assets.svgsHomeS,
          iconInactive: Assets.svgsHome,
          lottieActive: Assets.lottieStudentBook,
          labelKey: "home",
        ),
        const NavItemData(
          iconActive: Assets.svgsLibraryS,
          iconInactive: Assets.svgsLibrary,
          lottieActive: Assets.lottieStudentLibrary,
          labelKey: "library",
        ),
        const NavItemData.empty(),
        const NavItemData(
          iconActive: Assets.svgsActiveTeacherCourses,
          iconInactive: Assets.svgsInactiveTeacherCourses,
          lottieActive: Assets.lottieStudentCourse,
          labelKey: "my_classes",
        ),
        const NavItemData(
          iconActive: Assets.svgsMenuS,
          iconInactive: Assets.svgsMenu,
          lottieActive: Assets.lottieStudentMenu,
          labelKey: "menu",
        ),
      ];

  @override
  bool get showFab => true;
}

// ─────────────────────────────────────────────
// Guest — same as student for now
// ─────────────────────────────────────────────
class GuestRole extends StudentRole {}

// ─────────────────────────────────────────────
// Parent — coming soon
// ─────────────────────────────────────────────
class ParentRole extends UserRole {
  @override
  List<AppTab> get tabs => [
        AppTab.home,
        AppTab.library,
        AppTab.empty,
        AppTab.notifications,
        AppTab.menu,
      ];

  @override
  List<NavItemData> get navItemsData => [
        const NavItemData(
          iconActive: Assets.svgsParentHomeActive,
          iconInactive: Assets.svgsParentHomeInactive,
          lottieActive: Assets.lottieParentUsers,
          labelKey: "home",
        ),
        const NavItemData(
          // replace with parent-specific asset when ready
          iconActive: Assets.svgsLibraryS,
          iconInactive: Assets.svgsLibrary,
          lottieActive: Assets.lottieParentLibrary,
          labelKey: "library",
        ),
        const NavItemData.empty(),
        const NavItemData(
          iconActive: Assets.svgsParentNotificationsActive,
          iconInactive: Assets.svgsParentNotificationsInactive,
          lottieActive: Assets.lottieParentBell,
          labelKey: "notifications",
          hasNotificationBadge: true,
        ),
        const NavItemData(
          iconActive: Assets.svgsMenuS,
          iconInactive: Assets.svgsMenu,
          lottieActive: Assets.lottieParentMenu,
          labelKey: "menu",
        ),
      ];

  @override
  bool get showFab => true;
}

// ─────────────────────────────────────────────
// Teacher — coming later
// ─────────────────────────────────────────────
class TeacherRole extends UserRole {
  @override
  List<AppTab> get tabs => [
        AppTab.home,
        AppTab.myClasses, // previously Placeholder
        AppTab.empty, // empty central button
        AppTab.library, // previously Placeholder (Analytics)
        AppTab.menu,
      ];

  @override
  List<NavItemData> get navItemsData => [
        const NavItemData(
          iconActive: Assets.svgsTeacherHomeActive,
          iconInactive: Assets.svgsTeacherHomeInactive,
          lottieActive: Assets.lottieTeacherHome,
          labelKey: "home",
        ),
        const NavItemData(
          iconActive: Assets.svgsActiveTeacherCourses,
          iconInactive: Assets.svgsInactiveTeacherCourses,
          lottieActive: Assets.lottieTeacherCourses,
          labelKey: "my_classes",
          hasCoursesBadge: true,
        ),
        const NavItemData.empty(),
        const NavItemData(
          iconActive: Assets.svgsLibraryS,
          iconInactive: Assets.svgsLibrary,
          lottieActive: Assets.lottieTeacherLibrary,
          labelKey: "library",
        ),
        const NavItemData(
          iconActive: Assets.svgsMenuS,
          iconInactive: Assets.svgsMenu,
          lottieActive: Assets.lottieTeacherMenu,
          labelKey: "menu",
        ),
      ];

  @override
  bool get showFab => true;
}

// ─────────────────────────────────────────────
// Factory
// ─────────────────────────────────────────────
UserRole resolveRole(String? userType) {
  // return TeacherRole();
  // /*
  return switch (userType) {
    'guest' => GuestRole(),
    'parent' => ParentRole(),
    'teacher' => TeacherRole(),
    _ => StudentRole(),
  };
  // */
}
