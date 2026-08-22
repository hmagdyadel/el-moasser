import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/device_utilities.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/helpers/user_utilities.dart';
import '../../../../core/routing/routes.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/login_bottom_sheet.dart';
import '../../../../core/theming/widgets/search_input.dart';
import '../../../../generated/assets.dart';
import '../../../../core/constants/app_enums.dart';
import '../../../landing/ui/widgets/qr_code_dialog_box.dart';
import '../../../subjects/data/model/subject_list_response.dart';
import '../../../subjects/ui/widgets/home_subject_card.dart';
import 'subject_card.dart';

enum CoursesTabType { gradeCourses, myCourses }

class CoursesGridTab extends StatefulWidget {
  final List<SubjectModel> courses;
  final CoursesTabType tabType;
  final VoidCallback? onViewAllTap;

  /// When true, renders the student home-style [HomeSubjectCard]; otherwise the
  /// default library [SubjectCard]. Only the student library opts in — the
  /// teacher library keeps the default card.
  final bool useHomeCard;

  const CoursesGridTab({
    super.key,
    required this.courses,
    required this.tabType,
    this.onViewAllTap,
    this.useHomeCard = false,
  });

  @override
  State<CoursesGridTab> createState() => _CoursesGridTabState();
}

class _CoursesGridTabState extends State<CoursesGridTab> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  Timer? _debounce;
  List<SubjectModel> _filtered = [];

  @override
  void initState() {
    super.initState();
    _filtered = widget.courses;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void didUpdateWidget(CoursesGridTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.courses != widget.courses) {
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
        // Normalize Alef variants
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ٱ', 'ا')
        // Normalize Teh Marbuta & Alef Maqsura
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        // Strip all Arabic diacritics (tashkeel: fatha, damma, kasra, sukun, shadda, etc.)
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670]'), '');
  }

  void _applySearch(String query) {
    if (query.trim().isEmpty) {
      setState(() => _filtered = widget.courses);
      return;
    }
    final lower = _normalizeArabic(query.trim().toLowerCase());
    setState(() {
      _filtered = widget.courses
          .where(
            (s) =>
                _normalizeArabic((s.name ?? '').toLowerCase()).contains(lower),
          )
          .toList();
    });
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
    final bool isWide = width.w > 800;
    // When showing the home-style card, mirror the student home grid layout
    // (columns + aspect ratio) so the cards are the exact same height as home.
    final crossAxisCount = widget.useHomeCard
        ? (isWide ? 4 : (isTablet ? 3 : 2))
        : (isTablet ? 3 : 2);
    final spacing = 15.0;

    final cardWidth = (width - edge * 2 - spacing * (crossAxisCount - 1)) / crossAxisCount;

    // 0.7 mirrors AllCoursesTab's cardWidth / 0.7, so a SubjectCard here has the
    // same proportions as the one in the all-books tab.
    final cardHeight = cardWidth / 0.7;
    final double childAspectRatio = widget.useHomeCard
        ? (isWide ? 0.85 : 0.78)
        : (cardWidth / cardHeight);

    if (widget.courses.isEmpty) {
      return Center(
        child: switch (widget.tabType) {
          CoursesTabType.gradeCourses => EmptyWidget(
            iconUrl: Assets.svgsEmptySubjects,
            title: "no_added_courses".tr(),
            subtitle: "no_added_courses_hint".tr(),
            customButtonLabel: "view_all".tr(),
            onCustomButtonTap: widget.onViewAllTap,
          ),
          CoursesTabType.myCourses => EmptyWidget(
            iconUrl: Assets.svgsEmptySubjects,
            title: "no_subscribed_courses".tr(),
            subtitle: "no_subscribed_courses_hint".tr(),
            customButtonLabel: "subscribe".tr(),
            onCustomButtonTap: () async {
              if (UserUtilities().isAuthenticated) {
                await showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  isDismissible: false,
                  backgroundColor: Colors.transparent,
                  builder: (_) {
                    return Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      child: const QrCodeDialogBox(),
                    );
                  },
                );
              } else {
                loginBottomSheet(context);
              }
            },
          ),
        },
      );
    }

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: edge),
          child: SearchInput(
            hint: "search_about_course".tr(),
            controller: _searchController,
            focusNode: _searchFocusNode,
          ),
        ),
        SizedBox(height: edge),
        Expanded(
          child: _filtered.isEmpty
              ? Center(
                  child: Column(
                    children: [
                      EmptyWidget(
                        iconUrl: Assets.svgsNoSearchResult,
                        title: "search_title".tr(),
                        subtitle: "search_hint".tr(),
                        customButtonLabel: "try_search_again".tr(),
                        onCustomButtonTap: () {
                          _searchController.clear();
                          _searchFocusNode.requestFocus();
                        },
                      ),
                    ],
                  ),
                )
              : Padding(
                  padding: EdgeInsets.symmetric(horizontal: edge),
                  child: GridView.builder(
                    itemCount: _filtered.length,
                    padding: EdgeInsets.only(bottom: 50.h),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: crossAxisCount,
                      crossAxisSpacing: spacing,
                      mainAxisSpacing: spacing,
                      childAspectRatio: childAspectRatio,
                    ),
                    itemBuilder: (context, index) {
                      final subject = _filtered[index];
                      onTap() => context.pushNamed(
                        UserUtilities().userDataForActiveAccount?.userType== UserTypeEnum.teacher.name?
                        Routes.teacherSubjectDetailsScreen:
                        Routes.subjectDetailsScreen,
                        arguments: subject,
                      );
                      return widget.useHomeCard
                          ? HomeSubjectCard(item: subject, onTap: onTap)
                          : SubjectCard(
                              item: subject,
                              width: cardWidth,
                              height: cardHeight,
                              isTablet: isTablet,
                              // Same cover preference as the all-books tab, so
                              // the two render the identical artwork.
                              preferLibraryIcon: true,
                              onTap: onTap,
                            );
                    },
                  ),
                ),
        ),
      ],
    );
  }
}
