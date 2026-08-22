
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/empty_widget.dart';
import '../../../../core/theming/widgets/learn_object_and_points_handle/open_learning_object.dart';
import '../../../../core/theming/widgets/public_tab_bar.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../data/model/bookmarks_response.dart';
import '../../logic/bookmarks_cubit.dart';
import '../../logic/bookmarks_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class BookmarksContent extends StatefulWidget {
  final BookmarksResponse? data;
  final bool isLoading;
  final bool hasSearchQuery;

  /// External [TabController] owned by the parent screen so it can reset the
  /// selected tab (e.g. when the search is cleared or the filter is reset).
  final TabController tabController;

  /// Called when the user taps "try again" on an empty-search-result view.
  /// The parent should clear the search input and re-focus it.
  final VoidCallback? onClearSearch;

  const BookmarksContent({
    super.key,
    required this.data,
    required this.isLoading,
    required this.hasSearchQuery,
    required this.tabController,
    this.onClearSearch,
  });

  @override
  State<BookmarksContent> createState() => _BookmarksContentState();
}

class _BookmarksContentState extends State<BookmarksContent> {
  final Map<String, bool> _expandedMap = {};

  bool _isExpanded(String subjectId) => _expandedMap[subjectId] ?? true;

  void _toggleExpanded(String subjectId) {
    setState(() {
      _expandedMap[subjectId] = !_isExpanded(subjectId);
    });
  }

  // ---------------------------------------------------------------------------
  // Badge counts — how many items are in each tab's data
  // ---------------------------------------------------------------------------

  int _countItems(List<LearningObjectSubject>? subjects) {
    if (subjects == null) return 0;
    return subjects.fold(0, (sum, s) => sum + (s.items?.length ?? 0));
  }

  List<int> _buildBadgeCounts(BookmarksResponse? data) {
    if (data == null || !widget.hasSearchQuery) {
      // Show badges only when a search / filter is active.
      return List.filled(5, 0);
    }
    return [
      _countItems(data.attachments),
      _countItems(data.dictionary),
      _countItems(data.videos),
      _countItems(data.interactiveElements),
      _countItems(data.assessments),
    ];
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: widget.isLoading,
      child: PublicTabBar(
        controller: widget.tabController,
        tabs: [
          'attachments'.tr(),
          'dictionary'.tr(),
          'videos'.tr(),
          'interactiveElements'.tr(),
          'exams'.tr(),
        ],
        badgeCounts: _buildBadgeCounts(widget.data),
        widgets: [
          _buildSubjectList(
            widget.data?.attachments,
            widget.hasSearchQuery,
          ),
          _buildSubjectList(
            widget.data?.dictionary,
            widget.hasSearchQuery,
          ),

          _buildSubjectList(
            widget.data?.videos,
            widget.hasSearchQuery,
          ),

          _buildSubjectList(
            widget.data?.interactiveElements,
            widget.hasSearchQuery,
          ),
          _buildSubjectList(
            widget.data?.assessments,
            widget.hasSearchQuery,
          ),
        ],
        onTabChanged: (_) => setState(() {}),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Subject list
  // ---------------------------------------------------------------------------

  Widget _buildSubjectList(
    List<LearningObjectSubject>? subjects,
    bool hasSearchQuery,
  ) {
    if (subjects == null) {
      return _buildEmpty(hasSearchQuery);
    }

    /// ✅ NEW: check if there are ANY visible items after filtering
    final hasVisibleItems = subjects.any((subject) {
      final items = subject.items ?? [];
      return items.isNotEmpty;
    });
    if (!hasVisibleItems) {
      return _buildEmpty(hasSearchQuery);
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.5),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final subject = subjects[index];
        //subject

        final items = subject.items ?? [];

        if (items.isEmpty) return const SizedBox.shrink();

        final subjectKey = subject.subjectId ?? "all";
        final expanded = _isExpanded(subjectKey);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Subject header ────────────────────────────────────────────
            PressScale(
              onTap: () => _toggleExpanded(subjectKey),
              child: Row(
                children: [
                  AnimatedRotation(
                    turns: expanded ? 0 : -0.25,
                    duration: const Duration(milliseconds: 250),
                    child: SvgPicture.asset(Assets.svgsDownArrow),
                  ),
                  SizedBox(width: edge * 0.7),
                  _buildSubjectIcon(subject.subjectIcon),
                  SizedBox(width: edge * 0.45),
                  TitleText(
                    text: '${subject.subjectName} •',
                    fontSize: 16,
                    color: mainGreenColor,
                  ),
                  SizedBox(width: edge * 0.45),
                  SubTitleText(

                    text: Localizations.localeOf(context).languageCode == 'ar'
                        ? subject.termName?.ar ?? ''
                        : subject.termName?.en ?? '',
                    fontSize: 16,
                    color: mainGreenColor,
                  ),
                ],
              ),
            ),
            SizedBox(height: edge * 0.5),

            // ── Items (animated expand / collapse) ────────────────────────
            AnimatedCrossFade(
              firstChild: Column(
                children: items
                    .map(
                      (item) => Padding(
                        padding: EdgeInsets.only(bottom: edge * 0.5),
                        child: _buildItemCard(item,),
                      ),
                    )
                    .toList(),
              ),
              secondChild: const SizedBox.shrink(),
              crossFadeState: expanded
                  ? CrossFadeState.showFirst
                  : CrossFadeState.showSecond,
              duration: const Duration(milliseconds: 300),
            ),
            SizedBox(height: edge * 0.5),
          ],
        );
      },
    );
  }

  // ---------------------------------------------------------------------------
  // Item card
  // ---------------------------------------------------------------------------

  Widget _buildItemCard(LearningObjectItem item,) {
    final state = context.read<BookmarksCubit>().state;
    final isItemLoading = state is LoLoading && state.id == item.id;

    return PressScale(
      onTap: isItemLoading ? null : () => _openItem(item),
      child: Container(
        padding: EdgeInsets.all(edge * 0.9),
        decoration: BoxDecoration(
          color: blue50,
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _buildItemIcon(item.typeIcon),
                    SizedBox(width: edge * 0.2),
                    Expanded(
                      child: SubTitleText(
                        text: item.title ?? '',
                        fontSize: 16,
                        color: blue800,
                        align: TextAlign.start,
                      ),
                    ),
                    SizedBox(width: edge * 0.3),
                    PressScale(
                      onTap: () => _toggleBookmark(item.id ?? ''),
                      child: SvgPicture.asset(
                        Assets.svgsBookmarkS,
                        colorFilter: const ColorFilter.mode(
                          mainOrangeColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: edge),
                Divider(color: blue100, thickness: 1),
                Row(
                  children: [
                    SubTitleText(
                      text: item.gradeName ?? '',
                      fontSize: 12,
                      color: blue400,
                    ),
                    SvgPicture.asset(
                      Assets.svgsAngleDoubleSmall,
                      width: 24.w,
                      height: 24.w,
                    ),
                    Expanded(child: TitleText(
                      text: item.nodeName ?? '',
                      fontSize: 12,
                      color: blue800,align: .start,
                    ),)
                  ],
                ),
              ],
            ),
            if (isItemLoading)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(radiusInput),
                  ),
                  child: const Center(child: CircularProgressIndicator()),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Icons
  // ---------------------------------------------------------------------------

  Widget _buildSubjectIcon(String? iconUrl) {
    if (iconUrl == null || iconUrl.isEmpty) {
      return SvgPicture.asset(
        Assets.svgsDefaultIcon,
        width: 42.w,
        height: 42.w,
      );
    }
    if (iconUrl.endsWith('.svg')) {
      return SvgPicture.network(
        iconUrl,
        width: 42.w,
        height: 42.w,
        placeholderBuilder: (_) =>
            SvgPicture.asset(Assets.svgsDefaultIcon, width: 42.w, height: 42.w),
      );
    }
    return CachedNetworkImage(imageUrl: iconUrl, width: 42.w, height: 42.w);
  }

  Widget _buildItemIcon(String? iconUrl) {
    if (iconUrl == null || iconUrl.isEmpty) {
      return SvgPicture.asset(
        Assets.svgsDefaultIcon,
        width: 24.w,
        height: 24.w,
      );
    }
    if (iconUrl.endsWith('.svg')) {
      return SvgPicture.network(
        iconUrl,
        width: 24.w,
        height: 24.w,
        placeholderBuilder: (_) =>
            SvgPicture.asset(Assets.svgsDefaultIcon, width: 24.w, height: 24.w),
      );
    }
    return CachedNetworkImage(imageUrl: iconUrl, width: 24.w, height: 24.w);
  }

  // ---------------------------------------------------------------------------
  // Actions
  // ---------------------------------------------------------------------------

  Future<void> _toggleBookmark(String itemId) async {
    final cubit = context.read<BookmarksCubit>();
    final success = await cubit.removeBookmark(itemId);
    if (mounted) {
      if (success) {
        context.showSuccessToast('item_unbookmarked'.tr());
      } else {
        context.showErrorToast('bookmark_error'.tr());
      }
    }
  }

  Future<void> _openItem(LearningObjectItem item,) async {
    final lo = await context.read<BookmarksCubit>().getLoData(item.id ?? '');
    if (!mounted) return;
    openLearningObject(
        context: context, learningObject: lo!,

        //isRTL: isRTL

    );
  }

  Widget _buildEmpty(bool hasSearchQuery) {
    if (hasSearchQuery) {
      return EmptyWidget(
        iconUrl: Assets.svgsNoSearchResult,
        title: 'search_title'.tr(),
        subtitle: 'search_hint'.tr(),
        customButtonLabel: "try_search_again".tr(),
        onCustomButtonTap: widget.onClearSearch,
      );
    }

    return EmptyWidget(
      iconUrl: Assets.svgsEmptyBookmarks,
      title: 'no_items_bookmarked'.tr(),
      subtitle: 'no_items_bookmarked_hint'.tr(),
      backToHome: true,
    );
  }
}
