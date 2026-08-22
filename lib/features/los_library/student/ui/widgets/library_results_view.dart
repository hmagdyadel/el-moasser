import 'dart:math' as math;

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../core/constants/dimensions_constants.dart';
import '../../../../../core/helpers/font_helper.dart';
import '../../../../../core/theming/managers/color_manager.dart';
import '../../../../../core/theming/widgets/empty_widget.dart';
import '../../../../../core/theming/widgets/loader.dart';
import '../../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../../generated/assets.dart';
import '../../logic/los_library_cubit.dart';
import '../../logic/los_library_state.dart';
import 'library_item_card.dart';

/// Results section of the library: the results count plus the grid, including
/// loading (skeleton), empty and failure states.
class LibraryResultsView extends StatelessWidget {
  const LibraryResultsView({super.key});

  static const double _gridSpacing = 8;

  /// Responsive grid: 2 columns on a phone, 3 on a tablet or a phone in
  /// landscape, and 4–5 on very wide screens. The cell height is derived from
  /// the card's own layout (a 4:3 thumbnail plus the fixed text block beneath
  /// it) so items keep their shape at every width with no fixed item size.
  SliverGridDelegateWithFixedCrossAxisCount _gridDelegate(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final screenWidth = size.width;
    final crossAxisCount = screenWidth >= 1200
        ? 5
        : screenWidth >= 900
            ? 4
            : screenWidth >= 600
                ? 3
                : 2;

    final cellWidth =
        (screenWidth - 2 * edge - (crossAxisCount - 1) * _gridSpacing) /
            crossAxisCount;
    // The thumbnail sits inside the card's padding, so subtract it before
    // applying the ratio used by LibraryItemCard (aspectRatio = width / height).
    final imageWidth = cellWidth - 2 * (edge * 0.4);
    final imageHeight = imageWidth / LibraryItemCard.thumbnailAspectRatio;

    // Reserve exactly the height the card's text actually renders at. We reuse
    // FontHelper.resolve — the same function TitleText/SubTitleText use — so the
    // reservation can never drift from the real font size (tablet scaling and
    // clamping included). The node name is reserved at 16 rather than its actual
    // 11 as deliberate headroom; SubTitleText does honour the size it is given.
    final subjectFont = FontHelper.resolve(context, 14); // TitleText, one line
    final nodeFont = FontHelper.resolve(context, 16); // SubTitleText, two lines

    // The subject row also carries the 3-dot menu, so it never renders shorter
    // than the icon plus its padding no matter how small the font resolves to.
    // Reserving only the text height left the row short on narrow screens,
    // where FontHelper clamps the font down to its 10pt floor.
    final subjectRowHeight = math.max(subjectFont * 1.3, LibraryItemCard.subjectRowMinHeight);

    // subject (1 line) + node (2 lines) + the fixed name box + the spacings and
    // card padding around them, plus a small safety margin. The name sits in a
    // fixed box (LibraryItemCard.nameBoxHeight), while the node can wrap to two
    // lines.
    final textBlockHeight = subjectRowHeight + // subject name row, one line
        (2 * nodeFont * 1.4) + // node name, two lines
        LibraryItemCard.nameBoxHeight + // learning-object name box
        (edge * 0.2 + edge * 0.1) + // inter-text spacing
        (edge * 0.35) + // gap between image and text
        (2 * edge * 0.4) + // card vertical padding
        8; // safety margin
    final cellHeight = imageHeight + textBlockHeight;

    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: crossAxisCount,
      crossAxisSpacing: _gridSpacing,
      mainAxisSpacing: _gridSpacing,
      childAspectRatio: cellWidth / cellHeight,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCount(),
        _buildResults(),
      ],
    );
  }

  Widget _buildCount() {
    return BlocBuilder<LosLibraryCubit, LosLibraryState>(
      builder: (context, state) {
        final count = state.maybeWhen(
          // The keyword is part of the query now, so the server total already
          // is the number of matches.
          success: (items, totalCount, types, hasReachedMax, isPaginating) => totalCount,
          orElse: () => 0,
        );
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.7),
          child: SubTitleText(
            text: "search_results_count".tr(
              args: [NumberFormat.decimalPattern().format(count)],
            ),
          ),
        );
      },
    );
  }

  Widget _buildResults() {
    return BlocBuilder<LosLibraryCubit, LosLibraryState>(
      builder: (context, state) {
        return state.map(
          initial: (_) => const SizedBox.shrink(),
          loading: (_) => Skeletonizer(
            enabled: true,
            child: GridView.builder(
              padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.7),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: _gridDelegate(context),
              itemCount: 6,
              itemBuilder: (context, index) {
                return LibraryItemCard(
                  isLoading: true,
                  learningObject: LearningObjectModel(
                    name: "Sample long text for skeletonizer to cover",
                    subjectName: "Sample Sub",
                    nodeName: "Sample node name here",
                  ),
                );
              },
            ),
          ),
          failure: (state) => Padding(
            padding: const EdgeInsets.all(32.0),
            child: Center(child: Text(state.error)),
          ),
          success: (state) {
            final items = state.items;
            if (items.isEmpty) {
              return Padding(
                padding: EdgeInsets.only(top: edge * 4),
                child: EmptyWidget(
                  iconUrl: Assets.svgsNoContent,
                  title: "no_data_found".tr(),
                  subtitle: "try_adjusting_filters".tr(),
                  haveButton: false,
                ),
              );
            }
            return Column(
              children: [
                GridView.builder(
                  padding: EdgeInsets.symmetric(horizontal: edge, vertical: edge * 0.7),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: _gridDelegate(context),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return LibraryItemCard(learningObject: items[index]);
                  },
                ),
                if (state.isPaginating)
                  SafeArea(
                    top: false,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Center(child: Loader(color: mainBlueColor)),
                    ),
                  ),
                const SizedBox(height: 32), // Add spacing at the bottom
              ],
            );
          },
        );
      },
    );
  }
}
