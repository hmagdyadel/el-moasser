import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/public_tab_bar.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../../home/ui/student_home/widgets/notifications_avatar.dart';
import '../../data/models/library_response.dart';
import '../../logic/library_cubit.dart';
import '../../logic/library_states.dart';
import '../widgets/all_courses_tab.dart';
import '../widgets/course_grid_tab.dart';
import '../widgets/library_shimmer_loading.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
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
          Padding(
            padding: EdgeInsets.symmetric(horizontal: edge),
            child: NotificationsAvatar(),
          ),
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
              initial: () => const LibraryShimmerLoading(),
              loading: () => const LibraryShimmerLoading(),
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
      height: MediaQuery.of(context).size.height,
      child: _buildTabs(data),
    );
  }
  Widget _buildTabs(LibraryResponse data) {
    return PublicTabBar(
      initialIndex: _tabController.value,
      tabs: ["all_courses".tr(), "grade_courses".tr(), "my_courses".tr()],
      widgets: [
        AllCoursesTab(groups: data.allCourses ?? [], filters: data.filters),
        CoursesGridTab(
          courses: data.gradeCourses ?? [],
          tabType: CoursesTabType.gradeCourses,
          onViewAllTap: () => _tabController.value = 0,
          useHomeCard: true,
        ),
        CoursesGridTab(
          courses: data.myCourses ?? [],
          tabType: CoursesTabType.myCourses,
          useHomeCard: true,
        ),
      ],
    );
  }
}
