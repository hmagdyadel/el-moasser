import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/helpers/extensions.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../data/model/bookmarks_response.dart';
import '../logic/bookmarks_cubit.dart';
import '../logic/bookmarks_states.dart';
import 'widgets/bookmarks_content.dart';
import 'widgets/bookmarks_search_and_filter_bar.dart';

class BookMarksScreen extends StatefulWidget {
  const BookMarksScreen({super.key});

  @override
  State<BookMarksScreen> createState() => _BookMarksScreenState();
}

class _BookMarksScreenState extends State<BookMarksScreen>
    with TickerProviderStateMixin {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();

  late final TabController _tabController;

  static const int _tabCount = 5;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: _tabCount,
      vsync: this,
      animationDuration: Duration.zero,
    );

    context.read<BookmarksCubit>().getBookmarks();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Helpers
  // ---------------------------------------------------------------------------

  void _resetTabToFirst() {
    if (_tabController.index != 0) {
      _tabController.animateTo(0);
    }
  }

  // ---------------------------------------------------------------------------
  // Build
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return BlocListener<BookmarksCubit, BookmarksStates>(
      listener: (context, state) {
        state.whenOrNull(
          loError: (_) => context.showErrorToast('failed_to_open'.tr()),
        );
      },
      child: Scaffold(
        appBar: InnerAppBar(
          title: 'bookmarks'.tr(),
          backGroundColor: whiteColor,
          backBt: true,
        ),
        body: Column(
          children: [
            BookmarksSearchAndFilterBar(
              searchController: _searchController,
              searchFocusNode: _searchFocusNode,
              onSearchCleared: _resetTabToFirst,
              onFilterReset: _resetTabToFirst,
            ),
            Expanded(
              child: BlocBuilder<BookmarksCubit, BookmarksStates>(
                builder: (context, state) {
                  final cubit = context.read<BookmarksCubit>();
                  final isLoading = state is Loading || state is Initial;

                  final data = cubit.currentData ?? _skeletonData();

                  return BookmarksContent(
                    data: data,
                    isLoading: isLoading,
                    hasSearchQuery: cubit.hasSearchQuery,
                    tabController: _tabController,
                    onClearSearch: () {
                      _searchController.clear();
                      _searchFocusNode.requestFocus();
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Skeleton data
  // ---------------------------------------------------------------------------

  BookmarksResponse _skeletonData() {
    final fakeItems = List.generate(
      3,
          (j) => LearningObjectItem(
        id: 'sk_item_$j',
        title: 'Learning object title placeholder',
        gradeName: 'Grade name',
        nodeName: 'Node name',
        type: null,
      ),
    );

    final fakeSubjects = List.generate(
      2,
          (i) => LearningObjectSubject(
        subjectId: 'sk_subject_$i',
        subjectName: 'Subject name placeholder',
        subjectIcon: null,
        items: fakeItems,
      ),
    );

    return BookmarksResponse(
      assessments: fakeSubjects,
      videos: fakeSubjects,
      attachments: fakeSubjects,
      interactiveElements: fakeSubjects,
      dictionary: fakeSubjects,
    );
  }
}