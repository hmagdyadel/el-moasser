import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import 'package:el_moasser_app/core/theming/widgets/learn_object_and_points_handle/claim_point_listener.dart';
import '../../../../core/constants/app_enums.dart';
import '../logic/los_library_cubit.dart';
import 'widgets/library_filters_list.dart';
import 'widgets/library_results_view.dart';
import 'widgets/library_search_bar.dart';

class LosLibraryStudentScreen extends StatefulWidget {
  const LosLibraryStudentScreen({super.key});

  @override
  State<LosLibraryStudentScreen> createState() => _LosLibraryStudentScreenState();
}

class _LosLibraryStudentScreenState extends State<LosLibraryStudentScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();
  final ScrollController _scrollController = ScrollController();

  bool get _isStudent =>
      UserUtilities().userDataForActiveAccount?.userType == UserTypeEnum.student.name;

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 400), () {
      if (!mounted) return;
      context.read<LosLibraryCubit>().search(_searchController.text);
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent * 0.95) {
      context.read<LosLibraryCubit>().loadMore();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _searchFocusNode.dispose();
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The sticky header (search + filter chips) plus an Expanded results area
      // fills the body exactly, so shrinking the body by the keyboard inset left
      // the fixed header taller than the space available and overflowed the
      // Column. The search field sits at the top and stays visible either way,
      // and the results keep scrolling behind the keyboard.
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        leading: const SizedBox.shrink(),
        title: TitleText(text: "items_library".tr(), fontSize: 20, color: mainBlueColor),
        leadingWidth: 0,
      ),
      body: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Sticky header: search + category tabs stay fixed while results scroll.
              LibrarySearchBar(controller: _searchController, focusNode: _searchFocusNode),
              Divider(color: blue100, thickness: 1),
              LibraryFiltersList(
                onFilterSelected: (typeId) =>
                    context.read<LosLibraryCubit>().changeTypeFilter(typeId),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => context.read<LosLibraryCubit>().refresh(),
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: const LibraryResultsView(),
                  ),
                ),
              ),
            ],
          ),
          // Students earn points from library items, so show the collect-points
          // dialog on a successful claim (openLearningObject only claims for
          // students). Other roles don't claim, so the listener is student-only.
          if (_isStudent)
            ClaimPointListener(
              refreshFun: () => context.read<LosLibraryCubit>().refresh(),
            ),
        ],
      ),
    );
  }
}
