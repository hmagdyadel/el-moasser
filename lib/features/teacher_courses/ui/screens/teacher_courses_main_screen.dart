import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/models/subscribers_model.dart';
import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/public_tab_bar.dart';
import '../../../../core/theming/widgets/qr_scanner.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../home/ui/student_home/widgets/notifications_avatar.dart';
import '../../../subjects/data/model/subject_list_response.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../generated/assets.dart';
import '../../data/models/teacher_courses.dart';
import '../../logic/teacher_courses_main_cubit.dart';
import '../../logic/teacher_courses_main_state.dart';
import '../widgets/teacher_courses.dart';
import '../widgets/teacher_courses_filter_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherCoursesMainScreen extends StatefulWidget {
  const TeacherCoursesMainScreen({super.key});

  @override
  State<TeacherCoursesMainScreen> createState() =>
      _TeacherCoursesMainScreenState();
}

class _TeacherCoursesMainScreenState extends State<TeacherCoursesMainScreen> {
  final _tabController = ValueNotifier<int>(0);
  late final cubit = context.read<TeacherCoursesMainCubit>();

  @override
  void initState() {
    super.initState();
    cubit.getTeacherCourses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.only(top: edge, bottom: edge),
          child: TitleText(
            text: "courses".tr(),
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
          cubit.getTeacherCourses(isArchived: _tabController.value == 1);
        },
        child: BlocBuilder<TeacherCoursesMainCubit, TeacherCoursesMainState>(
          builder: (context, state) {
            return state.when(
              initial: () => _buildScrollableTabs(),
              loading: () => _buildScrollableTabs(),
              empty: () => _buildScrollableTabs(),
              error: (message) => _buildScrollableTabs(),
              success: (data) => _buildScrollableTabs(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildScrollableTabs() {
    late final cubit = context.read<TeacherCoursesMainCubit>();
    var fakeData = TeacherCoursesModel(
      id: "fake_id",
      name: "Course Name",
      subject: SubjectModel(name: "name", gradeName: "grade name "),
      studentList: List.generate(3, (i) => SubscriberModel()),
    );
    var isCurrentLoading = cubit.state is LoadingTeacherCourse && (cubit.currentCourseList == null || cubit.currentCourseList!.isEmpty);
    var isArchivedLoading = cubit.state is LoadingTeacherCourse && (cubit.archivedCoursesList == null || cubit.archivedCoursesList!.isEmpty);

    var currentCourseList = isCurrentLoading
        ? List.generate(3, (_) => fakeData)
        : cubit.currentCourseList ?? [];
    var archivedCoursesList = isArchivedLoading
        ? List.generate(3, (_) => fakeData)
        : cubit.archivedCoursesList ?? [];
    return SizedBox(
      height: MediaQuery.of(context).size.height,

      child: PublicTabBar(
        initialIndex: _tabController.value,
        // The tab labels carry the course counts, which are blank while
        // loading — shimmer them and the filter icon along with the list.
        isLoading: isCurrentLoading || isArchivedLoading,
        onTabChanged: (index) {
          _tabController.value = index;
          // Both lists are fetched together on open (and after a filter or an
          // archive action), so a tab switch has nothing to load. Only fetch
          // when this tab has never been loaded — an empty list still counts
          // as loaded, so "no archived courses" doesn't refetch every switch.
          final isLoaded = index == 1
              ? cubit.archivedCoursesList != null
              : cubit.currentCourseList != null;
          final isFetching = cubit.state is LoadingTeacherCourse;
          if (!isLoaded && !isFetching) {
            cubit.getTeacherCourses(isArchived: index == 1);
          }
        },
        tabs: [
          "current_courses".tr(
            args: [
              isCurrentLoading
                  ? ""
                  : (cubit.currentCourseList?.length ?? 0).toString()
            ],
          ),
          "archived_courses".tr(
            args: [
              isArchivedLoading
                  ? ""
                  : (cubit.archivedCoursesList?.length ?? 0).toString()
            ],
          ),
        ],
        trailingWidget: Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: PressScale(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => const TeacherCoursesFilterBottomSheet(),
              );
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                SvgPicture.asset(
                  Assets.svgsFilter,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                ),
                if ((cubit.currentGradeId != null ? 1 : 0) +
                        (cubit.currentTermId != null ? 1 : 0) +
                        (cubit.currentSubjectId != null ? 1 : 0) >
                    0)
                  Positioned(
                    top: -4,
                    right: -4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        ((cubit.currentGradeId != null ? 1 : 0) +
                                (cubit.currentTermId != null ? 1 : 0) +
                                (cubit.currentSubjectId != null ? 1 : 0))
                            .toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        widgets: [
          TeacherCourses(
            isLoading: isCurrentLoading,
            list: currentCourseList,
            isArchived: false,
          ),
          TeacherCourses(
            isLoading: isArchivedLoading,
            list: archivedCoursesList,
            isArchived: true,
          ),
        ],
      ),
    );
  }
}
