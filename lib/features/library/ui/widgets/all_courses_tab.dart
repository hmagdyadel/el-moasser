import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/constants/app_enums.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/device_utilities.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/search_input.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/models/library_response.dart';
import '../../logic/library_cubit.dart';
import '../../logic/library_states.dart';
import 'main_filter_bottom_sheet.dart';
import 'subject_card.dart';

class AllCoursesTab extends StatefulWidget {
  final List<CourseGroup> groups;
  final LibraryFilters? filters;

  const AllCoursesTab({super.key, required this.groups, this.filters});

  @override
  State<AllCoursesTab> createState() => _AllCoursesTabState();
}

class _AllCoursesTabState extends State<AllCoursesTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  Timer? _debounce;
  List<CourseGroup> _filteredGroups = [];

  @override
  void initState() {
    super.initState();
    _filteredGroups = widget.groups;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void didUpdateWidget(AllCoursesTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.groups != widget.groups) {
      _applySearch(_searchController.text);
    }
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      _applySearch(_searchController.text);
    });
  }

  String _normalizeArabic(String text) {
    return text
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ٱ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '');
  }

  void _applySearch(String query) {
    if (query.trim().isEmpty) {
      setState(() => _filteredGroups = widget.groups);
      return;
    }

    final lower = _normalizeArabic(query.trim().toLowerCase());

    final result = widget.groups
        .map((group) {
      final matched = (group.subjects ?? [])
          .where((s) => _normalizeArabic(
        (s.name ?? '').toLowerCase(),
      ).contains(lower))
          .toList();

      if (matched.isEmpty) return null;

      return CourseGroup(
        gradeId: group.gradeId,
        gradeName: group.gradeName,
        educationTypeId: group.educationTypeId,
        educationTypeName: group.educationTypeName,
        subjects: matched,
      );
    })
        .whereType<CourseGroup>()
        .toList();

    setState(() => _filteredGroups = result);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);

    final isTablet = DeviceUtilities().isTablet(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;

        final double visibleCards = isTablet ? 3 : 2.15;
        const double spacing = 15;

        final double totalSpacing = spacing * (visibleCards - 1);

        final double cardWidth =
            (availableWidth - (edge * 2) - totalSpacing) / visibleCards;

        final double cardHeight = cardWidth / 0.7;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔍 Search + Filter
            Padding(
              padding: EdgeInsets.symmetric(horizontal: edge),
              child: Row(
                children: [
                  Expanded(
                    child: SearchInput(
                      hint: "search_about_course".tr(),
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                    ),
                  ),
                  SizedBox(width: edge * 0.4),
                  GestureDetector(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => MainFilterBottomSheet(
                          filters: widget.filters ?? LibraryFilters(),
                          cubit: context.read<LibraryCubit>(),
                        ),
                      );
                    },
                    child: BlocBuilder<LibraryCubit, LibraryStates>(
                      builder: (context, state) {
                        final count =
                            context.read<LibraryCubit>().appliedFiltersCount;

                        return Container(
                          padding: EdgeInsets.all(edge * 0.5),
                          decoration: BoxDecoration(
                            color: blue50,
                            borderRadius:
                            BorderRadius.circular(radiusInput),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              SvgPicture.asset(
                                Assets.svgsFilter,
                                height: 24,
                                width: 24,
                                colorFilter: UserUtilities().userDataForActiveAccount?.userType== UserTypeEnum.teacher.name
                                    ?  ColorFilter.mode(mainBlueColor, BlendMode.srcIn)
                                    : null,
                              ),
                              if (count > 0)
                                PositionedDirectional(
                                  top: -9,
                                  start: -9,
                                  child: Container(
                                    alignment: Alignment.center,
                                    decoration: const BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    constraints: const BoxConstraints(
                                      minWidth: 22,
                                      minHeight: 22,
                                    ),
                                    child: TitleText(
                                      text: count > 99
                                          ? '99+'
                                          : count.toString(),
                                      align: TextAlign.center,
                                      fontSize: count < 10 ? 15 : 11,
                                      color: whiteColor,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: edge),

            /// 🧾 Content
            if (_filteredGroups.isEmpty)
              _searchController.text.trim().isEmpty
                  ? EmptyWidget(
                iconUrl: Assets.svgsEmptySubjects,
                title: "no_courses_in_library".tr(),
                subtitle: "no_courses_in_library_hint".tr(),
                haveButton: false,
              )
                  : Center(
                child: EmptyWidget(
                  iconUrl: Assets.svgsNoSearchResult,
                  title: "search_title".tr(),
                  subtitle: "search_hint".tr(),
                  customButtonLabel: "try_search_again".tr(),
                  onCustomButtonTap: () {
                    _searchController.clear();
                    _searchFocusNode.requestFocus();
                  },
                ),
              )
            else
              Expanded(
                child: ListView.separated(
                  itemCount: _filteredGroups.length,
                  padding: EdgeInsets.only(bottom: 50.h),
                  separatorBuilder: (_, _) => SizedBox(height: edge),
                  itemBuilder: (context, groupIndex) {
                    final group = _filteredGroups[groupIndex];
                    final subjects = group.subjects ?? [];

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Grade Title
                        Padding(
                          padding:
                          EdgeInsets.symmetric(horizontal: edge),
                          child: TitleText(
                            text: group.gradeName ?? '',
                            fontSize: 16,
                            color: blue800,
                          ),
                        ),
                        SizedBox(height: edge * 0.5),

                        /// Horizontal List
                        SizedBox(
                          height: cardHeight,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            padding:
                            EdgeInsets.symmetric(horizontal: edge),
                            itemCount: subjects.length,
                            separatorBuilder: (_, _) =>
                            const SizedBox(width: 15),
                            itemBuilder: (context, index) {
                              return SubjectCard(
                                item: subjects[index],
                                width: cardWidth,
                                height: cardHeight,
                                isTablet: isTablet,
                                preferLibraryIcon: true,
                                onTap: () => context.pushNamed(
                                  UserUtilities().userDataForActiveAccount?.userType== UserTypeEnum.teacher.name?
                                  Routes.teacherSubjectDetailsScreen:
                                  Routes.subjectDetailsScreen,
                                  arguments: subjects[index],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}