import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/student_courses/logic/student_courses_cubit.dart';
import 'package:el_moasser_app/features/student_courses/logic/student_courses_state.dart';
import 'package:el_moasser_app/features/student_courses/ui/widgets/student_courses_list.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/theming/widgets/public_tab_bar.dart';
import '../../../../core/theming/widgets/qr_scanner.dart';
import '../../../home/ui/student_home/widgets/notifications_avatar.dart';
import '../widgets/join_course_bottom_sheet.dart';
import '../../data/models/student_course_model.dart';

class StudentCoursesScreen extends StatefulWidget {
  const StudentCoursesScreen({super.key});

  @override
  State<StudentCoursesScreen> createState() => _StudentCoursesScreenState();
}

class _StudentCoursesScreenState extends State<StudentCoursesScreen> {
  final _tabController = ValueNotifier<int>(0);
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  Timer? _debounce;
  late final StudentCoursesCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = context.read<StudentCoursesCubit>();
    _cubit.getCourses();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      setState(() => _searchQuery = _searchController.text);
    });
  }

  void _onTabChanged(int index) {
    _searchController.clear();
    _debounce?.cancel();
    setState(() {
      _tabController.value = index;
      _searchQuery = '';
    });
    // Both lists are fetched together on open (and after joining, archiving or
    // leaving a course), so a tab switch has nothing to load. Only fetch when
    // this tab has never been loaded.
    final isLoaded = index == 1 ? _cubit.archivedLoaded : _cubit.currentLoaded;
    final isFetching = _cubit.state.maybeWhen(loading: () => true, orElse: () => false);
    if (!isLoaded && !isFetching) {
      _cubit.getCourses(isArchived: index == 1);
    }
  }

  void _showJoinCourse() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      builder: (_) => const JoinCourseBottomSheet(),
    ).then((_) {
      if (mounted) _cubit.getCourses();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Padding(
          padding: EdgeInsets.only(top: edge, bottom: edge),
          child: TitleText(
            text: 'courses'.tr(),
            fontSize: 20,
            color: mainBlueColor,
          ),
        ),
        centerTitle: false,
        actions: [
          QrScanner(),
          const NotificationsAvatar(),
          // Matches the home/library/profile tabs: NotificationsAvatar brings its
          // own edge * 0.25 margin, so a full `edge` here keeps the icon at the
          // same distance from the screen edge and stops it jumping between tabs.
          SizedBox(width: edge),
        ],
      ),
      body: RefreshIndicator(
        backgroundColor: whiteColor,
        color: mainBlueColor,
        notificationPredicate: (n) => n.metrics.axis == Axis.vertical,
        onRefresh: () async => _cubit.getCourses(isArchived: _tabController.value == 1),
        child: BlocBuilder<StudentCoursesCubit, StudentCoursesState>(
          builder: (context, state) {
            final isLoading = state.maybeWhen(
              loading: () => true,
              orElse: () => false,
            );

            // Build skeleton fake items while loading
            final fakeCourse = StudentCourseModel(name: 'Course Name');
            final fakeList = List.generate(3, (_) => fakeCourse);

            final isCurrentLoading = isLoading && _cubit.currentCourseList.isEmpty;
            final isArchivedLoading = isLoading && _cubit.archivedCoursesList.isEmpty;

            final currentList = isCurrentLoading ? fakeList : _cubit.currentCourseList;
            final archivedList = isArchivedLoading ? fakeList : _cubit.archivedCoursesList;

            // Full empty: no courses at all
            final isEmpty = state.maybeWhen(
              empty: () => true,
              orElse: () => false,
            );
            if (isEmpty) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.75,
                  child: EmptyWidget(
                    iconUrl: Assets.svgsEmptySubjects,
                    title: 'no_courses_joined'.tr(),
                    subtitle: 'no_courses_joined_hint'.tr(),
                    haveButton: true,
                    customButtonLabel: 'join_course'.tr(),
                    customButtonColor: mainBlueColor.withValues(alpha: 0.15),
                    onCustomButtonTap: _showJoinCourse,
                  ),
                ),
              );
            }

            // Error state
            final isError = state.maybeWhen(
              error: (_) => true,
              orElse: () => false,
            );
            if (isError && _cubit.currentCourseList.isEmpty && _cubit.archivedCoursesList.isEmpty) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.75,
                  child: EmptyWidget(
                    iconUrl: Assets.svgsEmptySubjects,
                    title: 'no_courses_joined'.tr(),
                    subtitle: 'no_courses_joined_hint'.tr(),
                    haveButton: true,
                    customButtonLabel: 'join_course'.tr(),
                    customButtonColor: mainBlueColor.withValues(alpha: 0.15),
                    onCustomButtonTap: _showJoinCourse,
                  ),
                ),
              );
            }

            return PublicTabBar(
              initialIndex: _tabController.value,
              onTabChanged: _onTabChanged,
              // The tab labels carry the course counts, which are blank while
              // loading — shimmer them along with the list.
              isLoading: isCurrentLoading || isArchivedLoading,
              tabs: [
                'current_courses'.tr(
                  args: [isCurrentLoading ? "" : _cubit.currentCourseList.length.toString()],
                ),
                'archived_courses'.tr(
                  args: [isArchivedLoading ? "" : _cubit.archivedCoursesList.length.toString()],
                ),
              ],
              widgets: [
                StudentCoursesList(
                  isLoading: isCurrentLoading,
                  list: currentList,
                  isArchived: false,
                  searchQuery: _searchQuery,
                  searchController: _searchController,
                ),
                StudentCoursesList(
                  isLoading: isArchivedLoading,
                  list: archivedList,
                  isArchived: true,
                  searchQuery: _searchQuery,
                  searchController: _searchController,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
