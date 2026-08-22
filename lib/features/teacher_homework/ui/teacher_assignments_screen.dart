import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/teacher_inner_app_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart';
import '../../../core/theming/widgets/contributor_label.dart';
import '../../../core/theming/widgets/subscribers_avatars_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../core/routing/routes.dart';
import '../../../core/theming/widgets/search_input.dart';
import '../../../generated/assets.dart';
import '../../../core/helpers/extensions.dart';
import '../logic/homework_cubit.dart';
import '../logic/homework_states.dart';
import 'widgets/homework_actions_bottom_sheet.dart';
import 'widgets/homework_sort_bottom_sheet.dart';
import 'widgets/homework_filter_bottom_sheet.dart';
import '../data/model/homework_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeacherAssignmentsScreen extends StatefulWidget {
  const TeacherAssignmentsScreen({super.key});

  @override
  State<TeacherAssignmentsScreen> createState() => _TeacherAssignmentsScreenState();
}

class _TeacherAssignmentsScreenState extends State<TeacherAssignmentsScreen> {
  int _selectedTabIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  HomeworkSortOrder _currentSortOrder = HomeworkSortOrder.sentScheduledReady;

  /// Mirrors the cubit's status filter for the sheet and the badge. The fetch
  /// itself is filtered server side, so this is display state only.
  HomeworkStatus? _currentFilter;
  String _searchQuery = "";
  Timer? _debounce;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final cubit = context.read<HomeworkCubit>();
    // Seed the order before the first fetch so the server agrees with what the
    // sort sheet already shows as selected.
    cubit.sortBy = _currentSortOrder.query;
    cubit.getHomeworkList();
    cubit.getArchivedHomeworkList();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
  }

  /// Pulls the next page once the user nears the end of the list.
  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      if (_selectedTabIndex == 0) {
        context.read<HomeworkCubit>().loadMoreHomework();
      } else {
        context.read<HomeworkCubit>().loadMoreArchivedHomework();
      }
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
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

  List<HomeworkItemModel> _applySearch(List<HomeworkItemModel> list) {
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
  List<HomeworkItemModel> _visibleHomework(List<HomeworkItemModel> source) =>
      _applySearch(source);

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
        title: "assignments".tr(),
        backGroundColor: whiteColor,
        backBt: true,
        actions: [
          Padding(
            padding: EdgeInsetsDirectional.only(end: edge),
            child: PressScale(
              onTap: () async {
                final result = await context.pushNamed(Routes.createHomework);
                if (result == true && context.mounted) {
                  context.showSuccessToast("assignment_created_successfully".tr());
                  context.read<HomeworkCubit>().getHomeworkList();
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
      body: BlocBuilder<HomeworkCubit, HomeworkStates>(
        builder: (context, state) {
          final cubit = context.read<HomeworkCubit>();
          final isLoading = state is LoadingHomework;

          // Both tabs are resolved so each counter matches its own visible rows.
          final activeList = _visibleHomework(cubit.homeworkList);
          final archivedList = _visibleHomework(cubit.archivedHomeworkList);

          // Copied rather than used directly: with no search active the helper
          // passes the cubit's own list straight through, and this must not be
          // a handle on the cubit's cache.
          //
          // No local sort — the order is a query parameter now. Sorting the
          // pages already fetched only ordered part of the set, so the list
          // reshuffled every time another page arrived.
          final currentList = List<HomeworkItemModel>.from(
            _selectedTabIndex == 0 ? activeList : archivedList,
          );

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
                                text: "${"my_assignments".tr()} (${activeList.length})",
                                color: whiteColor,
                                fontSize: 12,
                              )
                            : SubTitleText(
                                text: "${"my_assignments".tr()} (${activeList.length})",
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
                                text: "${"archive".tr()} (${archivedList.length})",
                                color: whiteColor,
                                fontSize: 12,
                              )
                            : SubTitleText(
                                text: "${"archive".tr()} (${archivedList.length})",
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
                        hint: "search_for_assignment".tr(), 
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
                          builder: (_) => HomeworkSortBottomSheet(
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
                          builder: (_) => HomeworkFilterBottomSheet(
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
                          title: _selectedTabIndex == 1 ? "no_archived_homework".tr() : "no_assignments".tr(),
                          subtitle: _selectedTabIndex == 1 ? "no_archived_homework_hint".tr() : "no_assignments_hint".tr(),
                          backToHome: false,
                          customButtonLabel: "add".tr(),
                          onCustomButtonTap: () async {
                            final result = await context.pushNamed(Routes.createHomework);
                            if (result == true && context.mounted) {
                              context.showSuccessToast("assignment_created_successfully".tr());
                              cubit.getHomeworkList();
                              cubit.getArchivedHomeworkList();
                            }
                          },
                        )
                      : RefreshIndicator(
                          onRefresh: () => _selectedTabIndex == 0 ? cubit.getHomeworkList() : cubit.getArchivedHomeworkList(),
                          child: ListView.separated(
                            controller: _scrollController,
                            padding: EdgeInsets.only(left: edge, right: edge, bottom: edge),
                            itemCount: isLoading ? 4 : currentList.length + (cubit.isLoadingMore ? 1 : 0),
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
                                  ? HomeworkItemModel(
                                      name: "Skeleton Item Name",
                                      courseName: "Skeleton Course Name",
                                      totalStudents: 15,
                                      solvedStudents: 10,
                                      startDate: DateTime.now(),
                                      endDate: DateTime.now().add(const Duration(days: 7)),
                                      isDraft: false,
                                    )
                                  : currentList[index];
                              return _buildHomeworkCard(context, item, isLoading: isLoading);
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

  Widget _buildHomeworkCard(BuildContext context, HomeworkItemModel item, {bool isLoading = false}) {
    final status = item.status;
    return PressScale(
      onTap: () async {
        final result = await Navigator.pushNamed(context, Routes.tHomeworkDetailsScreen, arguments: item);
        if (result == true && context.mounted) {
          final cubit = context.read<HomeworkCubit>();
          cubit.refreshHomework();
        }
      },
      child: Container(
        padding: EdgeInsets.all(edge * 0.8),
        decoration: BoxDecoration(color: blue50, borderRadius: BorderRadius.circular(radiusInput)),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(child: TitleText(text: item.name ?? '', color: mainBlueColor, fontSize: 16)),
                          const SizedBox(width: 5),
                          Flexible(
                            child: ContributorLabel(
                              // Missing flag is treated as "mine", so an
                              // unknown attribution is never credited.
                              isOwner: item.isCreatedByOwner ?? true,
                              name: item.creatorName,
                              imageUrl: item.creatorProfileImage,
                              gender: item.creatorGender,
                            ),
                          ),
                        ],
                      ),
                      if ((item.courseName ?? '').isNotEmpty) ...[
                        const SizedBox(height: 2),
                        SubTitleText(text: item.courseName!, color: blue400, fontSize: 13),
                      ],
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          SvgPicture.asset(Assets.svgsHomeWorkIcon),
                          const SizedBox(width: 4),
                          SubTitleText(text: item.formattedDateRange, color: blue400, fontSize: 14),
                        ],
                      ),
                    ],
                  ),
                ),
                PressScale(
                  onTap: () async {
                    String? result = await showHomeworkActionsBottomSheet(context, homeworkDetails: item);
                    if (!context.mounted) return;
                    if (result == 'archive') {
                      bool success = await context.read<HomeworkCubit>().archiveHomework(item);
                      if (success && context.mounted) {
                        context.showSuccessToast("assignment_archived_successfully".tr());
                      }
                    } else if (result == 'restore') {
                      bool success = await context.read<HomeworkCubit>().restoreHomework(item);
                      if (success && context.mounted) {
                        context.showSuccessToast("assignment_restored_successfully".tr());
                      }
                    } else if (result == 'delete') {
                      bool success = await context.read<HomeworkCubit>().deleteHomework(item);
                      if (success && context.mounted) {
                        context.showSuccessToast("assignment_deleted_successfully".tr());
                      }
                    }
                  },
                  child: SvgPicture.asset(
                    Assets.svgsDottedMenu,
                    colorFilter: const ColorFilter.mode(blue900, BlendMode.srcIn),
                  ),
                ),
              ],
            ),
            SizedBox(height: edge * 0.3),
            const Divider(color: blue100),
            Row(
              children: [
                SubscribersAvatarsWidget(
                  subscribers: item.studentAvatars ?? [],
                  availableWidth: 80.w,
                  sizeScale: 0.55,
                ),
                SizedBox(width: edge * 0.15),
                if (status == HomeworkStatus.sent) ...[
                  TitleText(text: "${item.solvedStudents ?? 0}", color: mainBlueColor, fontSize: 16),
                  SizedBox(width: edge * 0.15),
                  SubTitleText(
                    text: "/${item.totalStudents ?? 0} ${"student_solved".tr()}",
                    color: mainBlueColor,
                    fontSize: 14,
                  ),
                ] else ...[
                  TitleText(text: "${item.totalStudents ?? 0}", color: mainBlueColor, fontSize: 16),
                  SizedBox(width: edge * 0.15),
                  SubTitleText(text: "targeted_student".tr(), color: mainBlueColor, fontSize: 14),
                ],
                const Spacer(),
                _buildStatusBadge(status, isLoading: isLoading),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(HomeworkStatus status, {bool isLoading = false}) {
    // During the skeleton state the placeholder item resolves to a "scheduled"
    // status, whose orange badge bleeds through the shimmer. Show a neutral
    // blue200 chip while loading instead of the status color.
    if (isLoading) {
      return GoButton(
        fun: () {},
        titleKey: 'scheduled'.tr(),
        w: 90,
        hi: 25,
        fontSize: 12,
        btColor: blue200,
        textColor: blue200,
      );
    }
    switch (status) {
      case HomeworkStatus.sent:
        return GoButton(
          fun: () {},
          titleKey: 'sent'.tr(),
          w: 80,
          hi: 25,
          fontSize: 12,
          btColor: mainBlueColor,
          textColor: whiteColor,
          icon: const Icon(Icons.check, color: whiteColor, size: 16),
        );
      case HomeworkStatus.scheduled:
        return GoButton(
          fun: () {},
          titleKey: 'scheduled'.tr(),
          w: 90,
          hi: 25,
          fontSize: 12,
          btColor: mainOrangeColor,
          textColor: whiteColor,
          icon: SvgPicture.asset(
            Assets.svgsProgressEnd,
            colorFilter: ColorFilter.mode(whiteColor, BlendMode.srcIn),
            width: 12,
            height: 12,
          ),
        );
      case HomeworkStatus.readyToSend:
        return GoButton(
          fun: () {},
          titleKey: 'ready_to_send'.tr(),
          w: 80,
          hi: 25,
          fontSize: 12,
          btColor: blue100,
          textColor: blue400,
        );
    }
  }
}
