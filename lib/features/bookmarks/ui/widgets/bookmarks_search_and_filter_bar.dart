import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/search_input.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../generated/assets.dart';
import '../../logic/bookmarks_cubit.dart';
import '../../logic/bookmarks_states.dart';
import 'bookmarks_filter_bottom_sheet.dart';

class BookmarksSearchAndFilterBar extends StatefulWidget {
  final TextEditingController searchController;
  final FocusNode searchFocusNode;

  /// Called after the cubit's [clearSearch] when the search field becomes empty.
  final VoidCallback? onSearchCleared;

  /// Called after the cubit's [resetSubjectFilter] is triggered from inside the
  /// filter bottom sheet — forwarded up so the screen can reset the tab.
  final VoidCallback? onFilterReset;

  const BookmarksSearchAndFilterBar({
    super.key,
    required this.searchController,
    required this.searchFocusNode,
    this.onSearchCleared,
    this.onFilterReset,
  });

  @override
  State<BookmarksSearchAndFilterBar> createState() =>
      _BookmarksSearchAndFilterBarState();
}

class _BookmarksSearchAndFilterBarState
    extends State<BookmarksSearchAndFilterBar> {
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    widget.searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 400), () {
      final query = widget.searchController.text;

      if (query.trim().isEmpty) {
        context.read<BookmarksCubit>().clearSearch();
      } else {
        context.read<BookmarksCubit>().searchBookmarks(query);
      }
    });
  }
  @override
  void dispose() {
    _debounce?.cancel();
    widget.searchController.removeListener(_onSearchChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: edge),
      child: Row(
        children: [
          Expanded(
            child: SearchInput(
              hint: 'bookmarks_search_hint'.tr(),
              controller: widget.searchController,
              focusNode: widget.searchFocusNode,
            ),
          ),
          SizedBox(width: edge * 0.4),
          GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (sheetContext) => BlocProvider.value(
                  value: context.read<BookmarksCubit>(),
                  child: BookmarksFilterBottomSheet(
                    onFilterReset: widget.onFilterReset,
                  ),
                ),
              );
            },
            child: BlocBuilder<BookmarksCubit, BookmarksStates>(
              builder: (context, state) {
                final count =
                    context.read<BookmarksCubit>().selectedSubjectIds.length;

                return Container(
                  padding: EdgeInsets.all(edge * 0.5),
                  decoration: BoxDecoration(
                    color: blue50,
                    borderRadius: BorderRadius.circular(radiusInput),
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      SvgPicture.asset(
                        Assets.svgsFilter,
                        height: 24,
                        width: 24,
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
                              text: count > 99 ? '99+' : count.toString(),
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
    );
  }
}