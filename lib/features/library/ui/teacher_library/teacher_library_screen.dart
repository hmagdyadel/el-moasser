import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/public_tab_bar.dart';
import '../../../../core/theming/widgets/qr_scanner.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../home/ui/student_home/widgets/notifications_avatar.dart';
import '../../data/models/library_response.dart';
import '../../logic/library_cubit.dart';
import '../../logic/library_states.dart';
import '../widgets/all_courses_tab.dart';
import '../widgets/course_grid_tab.dart';
import '../widgets/teacher_library_shimmer_loading.dart';

class TeacherLibraryScreen extends StatefulWidget {
  const TeacherLibraryScreen({super.key});

  @override
  State<TeacherLibraryScreen> createState() => _TeacherLibraryScreenState();
}

class _TeacherLibraryScreenState extends State<TeacherLibraryScreen> {
  final _tabController = ValueNotifier<int>(0);
  @override
  void initState() {
    super.initState();
    context.read<LibraryCubit>().getLibraryContent();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.only(top: edge, bottom: edge),
          child: TitleText(
            text: "library".tr(),
            fontSize: 20,
            color: mainBlueColor,
          ),
        ),
        centerTitle: false,
        actions: [
          QrScanner(),
          NotificationsAvatar(),
          // NotificationsAvatar brings its own edge * 0.25 margin, so a full
          // `edge` here matches the teacher home header and every student tab,
          // keeping the icon at the same distance from the screen edge.
          SizedBox(width: edge),
        ],
      ),
      body: RefreshIndicator(
        backgroundColor: whiteColor,
        color: mainBlueColor,
        notificationPredicate: (notification) =>
            notification.metrics.axis == Axis.vertical,
        onRefresh: () async {
          await context.read<LibraryCubit>().getLibraryContent();
        },
        child: BlocBuilder<LibraryCubit, LibraryStates>(
          builder: (context, state) {
            return state.when(
              initial: () => const TeacherLibraryShimmerLoading(),
              loading: () => const TeacherLibraryShimmerLoading(),
              empty: () => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.7,
                  child: EmptyWidget(
                    iconUrl: Assets.svgsEmptySubjects,
                    title: "no_added_courses".tr(),
                    subtitle: "no_added_courses_hint".tr(),
                  ),
                ),
              ),
              error: (message) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.7,
                  child: EmptyWidget(
                    iconUrl: Assets.svgsEmptySubjects,
                    title: "no_added_courses".tr(),
                    subtitle: "no_added_courses_hint".tr(),
                  ),
                ),
              ),
              filtered: (data) => _buildScrollableTabs(data),
              success: (data) => _buildScrollableTabs(data),
            );
          },
        ),
      ),
    );
  }
  Widget _buildScrollableTabs(LibraryResponse data) {
    return SizedBox(
      height: height.h,
      child: _buildTabs(data),
    );
  }
  Widget _buildTabs(LibraryResponse data) {
    return PublicTabBar(
      initialIndex: _tabController.value,
      tabs: ["gps_books".tr(), "studied_books".tr(),],
      widgets: [
        AllCoursesTab(groups: data.allCourses ?? [], filters: data.filters),
        // No useHomeCard: the studied-books tab renders the same library
        // SubjectCard as the gps-books tab beside it, rather than the
        // student-home card.
        CoursesGridTab(
          courses: data.myCourses ?? [],
          tabType: CoursesTabType.myCourses,
        ),
      ],
    );
  }
}
