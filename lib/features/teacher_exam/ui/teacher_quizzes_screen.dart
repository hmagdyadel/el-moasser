import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/teacher_inner_app_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import '../../../core/routing/routes.dart';
import '../../../core/theming/widgets/search_input.dart';
import '../../../generated/assets.dart';
import '../../../core/helpers/extensions.dart';
import '../exam_card.dart';
import '../logic/exams_list/exams_cubit.dart';
import '../logic/exams_list/exams_state.dart';
import 'widgets/exam_sort_bottom_sheet.dart';
import 'widgets/exam_filter_bottom_sheet.dart';
import '../data/model/exams_response.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherQuizzesScreen extends StatefulWidget {
  const TeacherQuizzesScreen({super.key});

  @override
  State<TeacherQuizzesScreen> createState() => _TeacherQuizzesScreenState();
}

class _TeacherQuizzesScreenState extends State<TeacherQuizzesScreen> {
  int _selectedTabIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  ExamSortOrder _currentSortOrder = ExamSortOrder.sentScheduledReady;

  /// Mirrors the cubit's status filter for the sheet and the badge. The fetch
  /// itself is filtered server side, so this is display state only.
  String? _currentFilter;
  String _searchQuery = "";
  Timer? _debounce;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<ExamsCubit>();
    // Seed the order before the first fetch so the server agrees with what the
    // sort sheet already shows as selected.
    cubit.sortBy = _currentSortOrder.query;
    cubit.getAllExams();
    cubit.getArchivedExams();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      if (_selectedTabIndex == 0) {
        context.read<ExamsCubit>().getAllExams(isLoadMore: true);
      } else {
        context.read<ExamsCubit>().getArchivedExams(isLoadMore: true);
      }
    }
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      setState(() => _searchQuery = _searchController.text);
    });
  }

  /// Normalizes Arabic text so search matches regardless of Alef/Teh-Marbuta
  /// variants and diacritics — mirrors the library search behaviour.
  String _normalizeArabic(String text) {
    return text
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ٱ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp(r'[ً-ٰٟ]'), '');
  }

  List<ExamModel> _applySearch(List<ExamModel> list) {
    if (_searchQuery.trim().isEmpty) return list;
    final query = _normalizeArabic(_searchQuery.trim().toLowerCase());
    return list
        .where((h) => _normalizeArabic((h.name ?? '').toLowerCase()).contains(query))
        .toList();
  }

  /// The rows a tab actually renders. The tab counters go through this too, so
  /// they report what the teacher can see instead of the unfiltered totals.
  ///
  /// Only search narrows the list here — the status filter is a query parameter
  /// now. Dropping matching rows after a page arrived meant a page of 20 could
  /// contribute one row, so a filtered list looked empty, and paging stopped
  /// early while the server still had matches.
  List<ExamModel> _visibleExams(List<ExamModel> source) => _applySearch(source);

  void _onTabChanged(int index) {
    // Reset the search when switching tabs so each tab starts fresh.
    // clear() notifies the listener (scheduling a debounce); cancel it after.
    _searchController.clear();
    _debounce?.cancel();
    setState(() {
      _selectedTabIndex = index;
      _searchQuery = "";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: TeacherInnerAppBar(
        title: "quizzes".tr(),
        backGroundColor: whiteColor,
        backBt: true,
        actions: [
          Padding(
            padding: EdgeInsetsDirectional.only(end: edge),
            child: PressScale(
              onTap: () async {
                // No course to scope to from this screen — AddExam lets the
                // teacher pick the subject, the way createHomework does.
                final result = await context.pushNamed(Routes.addExam);
                // No toast here — AddExam already reports success itself.
                if (result == true && context.mounted) {
                  context.read<ExamsCubit>().getAllExams();
                  context.read<ExamsCubit>().getArchivedExams();
                }
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: edge * 0.5, vertical: edge * 0.3),
                decoration: BoxDecoration(
                  color: secBlueColor,
                  borderRadius: BorderRadius.circular(radiusInput),
                ),
                child: Row(
                  children: [
                    TitleText(text: "add".tr(), color: mainBlueColor, fontSize: 14),
                    SizedBox(width: edge * 0.25),
                    Icon(Icons.add, color: mainBlueColor, size: 20),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
      body: BlocBuilder<ExamsCubit, ExamsStates>(
        builder: (context, state) {
          final cubit = context.read<ExamsCubit>();
          final isLoading = state is LoadingExams;

          // Client-side filtering: active tab shows non-archived, archived tab shows archived.
          // Both tabs are resolved so each counter matches its own visible rows.
          final activeVisible = _visibleExams(cubit.activeExams);
          final archivedVisible = _visibleExams(cubit.archivedExams);

          final currentList = List<ExamModel>.from(
            _selectedTabIndex == 0 ? activeVisible : archivedVisible,
          );

          // No local sort — the order is a query parameter now. Sorting the
          // pages already fetched only ordered part of the set, so the list
          // reshuffled every time another page arrived.

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: edge * 0.5),
              // The tab counts and the search/sort/filter row shimmer with the
              // list instead of sitting fully rendered above a loading screen.
              Skeletonizer(
                enabled: isLoading,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: edge),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PressScale(
                      onTap: () => _onTabChanged(0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _selectedTabIndex == 0 ? teacherBlack : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: _selectedTabIndex == 0
                            ? TitleText(
                                text: "current_courses".tr(args: [activeVisible.length.toString()]),
                                color: whiteColor,
                                fontSize: 12,
                              )
                            : SubTitleText(
                                text: "current_courses".tr(args: [activeVisible.length.toString()]),
                                color: blue400,
                                fontSize: 12,
                              ),
                      ),
                    ),
                    PressScale(
                      onTap: () => _onTabChanged(1),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: _selectedTabIndex == 1 ? teacherBlack : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: _selectedTabIndex == 1
                            ? TitleText(
                                text: "archived_courses".tr(args: [archivedVisible.length.toString()]),
                                color: whiteColor,
                                fontSize: 12,
                              )
                            : SubTitleText(
                                text: "archived_courses".tr(args: [archivedVisible.length.toString()]),
                                color: blue400,
                                fontSize: 12,
                              ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: edge),
              
              Padding(
                padding: EdgeInsets.symmetric(horizontal: edge),
                child: Row(
                  children: [
                    Expanded(
                      child: SearchInput(
                        hint: "search_for_quizzes".tr(), 
                        controller: _searchController,
                      ),
                    ),
                    SizedBox(width: edge * 0.4),
                    PressScale(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          // `_`, not `context`: the sheet is its own route and
                          // sits above the provider this screen's route made.
                          builder: (_) => ExamSortBottomSheet(
                            currentSortOrder: _currentSortOrder,
                            onApply: (newOrder) {
                              setState(() => _currentSortOrder = newOrder);
                              // Refetches both tabs from page one; the cubit
                              // keeps the order for every later page.
                              cubit.setSortBy(newOrder.query);
                            },
                          ),
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(edge * 0.5),
                        decoration: BoxDecoration(
                          color: blue50,
                          borderRadius: BorderRadius.circular(radiusInput),
                        ),
                        // Leaf: Skeletonizer can't bone a picture-painting
                        // widget, so without this the icon disappears while
                        // loading instead of shimmering.
                        child: Skeleton.leaf(
                          enabled: isLoading,
                          child: SvgPicture.asset(
                            Assets.svgsFilterList,
                            height: 24,
                            width: 24,
                            colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: edge * 0.4),
                    PressScale(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          // `_`, not `context`: the sheet is its own route and
                          // sits above the provider this screen's route made,
                          // so reading the cubit from it throws. The captured
                          // `cubit` above is the screen's.
                          builder: (_) => ExamFilterBottomSheet(
                            currentFilter: _currentFilter,
                            onApply: (status) {
                              setState(() => _currentFilter = status);
                              // Refetches both tabs from page one; the cubit
                              // keeps the status for every later page.
                              cubit.setStatusFilter(status);
                            },
                          ),
                        );
                      },
                      child: Badge(
                        // A dot, not a count: only one status can be active.
                        isLabelVisible: _currentFilter != null,
                        smallSize: 8,
                        backgroundColor: mainRedColor,
                        textColor: whiteColor,
                        child: Container(
                          padding: EdgeInsets.all(edge * 0.5),
                          decoration: BoxDecoration(
                            color: _currentFilter != null ? mainBlueColor.withValues(alpha: 0.15) : blue50,
                            borderRadius: BorderRadius.circular(radiusInput),
                            border: Border.all(
                              color: _currentFilter != null ? mainBlueColor : Colors.transparent,
                              width: 1.5,
                            ),
                          ),
                          child: Skeleton.leaf(
                            enabled: isLoading,
                            child: SvgPicture.asset(
                              Assets.svgsFilter,
                              height: 24,
                              width: 24,
                              colorFilter: ColorFilter.mode(mainBlueColor, BlendMode.srcIn),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
                  ],
                ),
              ),
              SizedBox(height: edge),

              Expanded(
                child: Skeletonizer(
                  enabled: isLoading,
                  child: currentList.isEmpty && !isLoading
                      ? EmptyWidget(
                          iconUrl: Assets.svgsEmptySubjects,
                          title: _selectedTabIndex == 1 ? "no_archived_quizzes".tr() : "no_quizzes".tr(),
                          subtitle: _selectedTabIndex == 1 ? "no_archived_quizzes_hint".tr() : "no_quizzes_hint".tr(),
                          backToHome: false,
                          customButtonLabel: "add".tr(),
                           onCustomButtonTap: () async {
                             final result = await context.pushNamed(Routes.addExam);
                             if (result == true && context.mounted) {
                               cubit.getAllExams();
                               cubit.getArchivedExams();
                             }
                           },
                        )
                      : RefreshIndicator(
                          onRefresh: () => _selectedTabIndex == 0
                              ? cubit.getAllExams()
                              : cubit.getArchivedExams(),
                          child: ListView.separated(
                            controller: _scrollController,
                            padding: EdgeInsets.only(left: edge, right: edge, bottom: edge),
                            itemCount: isLoading ? 4 : currentList.length + ((_selectedTabIndex == 0 ? cubit.isLoadingMore : cubit.archivedIsLoadingMore) ? 1 : 0),
                            separatorBuilder: (context, index) => SizedBox(height: edge),
                            itemBuilder: (context, index) {
                              if (!isLoading && index >= currentList.length) {
                                return Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: Loader(color: mainBlueColor),
                                  ),
                                );
                              }
                              final item = isLoading 
                                  ? ExamModel(
                                      name: "Skeleton Item Name",
                                      totalStudents: 15,
                                      solvedStudents: 10,
                                      startDate: DateTime.now(),
                                      dueDate: DateTime.now().add(const Duration(days: 7)),
                                    )
                                  : currentList[index];
                              return ExamCard(exam: item, courseName: true, isArchived: _selectedTabIndex == 1, isLoading: isLoading);
                            },
                          ),
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }




}
