import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart' as tr;
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/learn_object_and_points_handle/open_learning_object.dart';
import 'package:el_moasser_app/core/theming/widgets/learning_object_info.dart';
import 'package:el_moasser_app/core/theming/widgets/loader.dart' show Loader;
import 'package:el_moasser_app/core/theming/widgets/safe_image_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/share_and_rate_bottom_sheet.dart';
import 'package:el_moasser_app/features/teacher_courses/ui/screens/teacher_courses_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/title_text.dart';
import 'package:el_moasser_app/features/lesson_contents/data/models/lesson_contents_response.dart';
import 'package:el_moasser_app/features/video_player/ui/widgets/blur_container.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../logic/los_library_cubit.dart';

class LibraryItemCard extends StatefulWidget {
  final LearningObjectModel learningObject;
  final bool isLoading;

  /// Fixed height reserved for the learning-object name (up to two lines).
  /// Kept as a named constant so the card and the grid's cell-height
  /// calculation ([LibraryResultsView]) stay in sync instead of duplicating a
  /// magic number.
  static const double nameBoxHeight = 55;

  /// Aspect ratio of the thumbnail box. Matches the fixed 1500x1000 (3:2)
  /// images the backend sends, so the image fills the box with no letterboxing.
  /// Shared with the grid so its cell height tracks the same ratio.
  static const double thumbnailAspectRatio = 16 / 9;

  /// Floor height of the subject-name row. That row also carries the 3-dot menu
  /// — an 18px icon inside 4px padding — so it never renders shorter than this,
  /// however small the subject font resolves to. Shared with the grid, whose
  /// reservation previously counted only the text height and came up short.
  static const double subjectRowMinHeight = 18 + 2 * 4;

  const LibraryItemCard({super.key, required this.learningObject, this.isLoading = false});

  @override
  State<LibraryItemCard> createState() => _LibraryItemCardState();
}

class _LibraryItemCardState extends State<LibraryItemCard> {
  bool _isOpening = false;

  /// Re-fetches the full learning object by id before navigating so the player
  /// gets complete data (chapters, seek settings, resume position) that the
  /// paginated list payload omits — same pattern the bookmarks screen uses.
  Future<void> _openItem() async {
    if (_isOpening) return;
    final id = widget.learningObject.id;
    if (id == null || id.isEmpty) return;

    setState(() => _isOpening = true);
    final lo = await context.read<LosLibraryCubit>().getLoData(id);
    if (!mounted) return;
    setState(() => _isOpening = false);

    if (lo == null) {
      context.showErrorToast("unexpected_error".tr());
      return;
    }


    final result = await openLearningObject(context: context, learningObject: lo,);

    if (result is Map && result['isBookmarked'] != null && mounted) {
      final isBookmarked = result['isBookmarked'] as bool;
      if (isBookmarked != widget.learningObject.isBookmarked) {
        context.read<LosLibraryCubit>().toggleItemBookmarkLocally(id, isBookmarked);
      }
    }
  }

  /// Opens the share / rate / information menu.
  ///
  /// The full learning object is fetched first, for the same reason [_openItem]
  /// does it: the paginated list payload carries neither `shareLink` nor
  /// `description`, so with the list copy alone "share" and "item information"
  /// silently did nothing. The result of the sheet is then handled the way
  /// `LosWidget` handles it inside a subject, so the info and share-to-course
  /// entries actually open their sheets.
  Future<void> _openMenu() async {
    if (_isOpening) return;
    final id = widget.learningObject.id;
    if (id == null || id.isEmpty) return;

    setState(() => _isOpening = true);
    final lo = await context.read<LosLibraryCubit>().getLoData(id);
    if (!mounted) return;
    setState(() => _isOpening = false);

    if (lo == null) {
      context.showErrorToast("unexpected_error".tr());
      return;
    }

    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ShareAndRateBottomSheet(losModel: lo),
    );
    if (result == null || !mounted) return;

    if (result == 'info') {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => SingleChildScrollView(
          child: Wrap(
            children: [LearningObjectInfo(losModel: lo)],
          ),
        ),
      );
    } else if (result == 'courseShare') {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (_) => TeacherCoursesSheets(lo: lo),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final learningObject = widget.learningObject;
    final isLoading = widget.isLoading;

    return PressScale(
      onTap: isLoading ? null : _openItem,
      child: Stack(
        children: [
          Container(
            padding: EdgeInsets.all(edge * 0.4),
            decoration: BoxDecoration(
              color: isLoading ? blue50 : (learningObject.subjectColorCode ?? defaultColor).hexToColor(),
              borderRadius: BorderRadius.circular(radiusInput),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    // Aspect-ratio driven so the thumbnail scales with the card
                    // width across phones/tablets/landscape instead of being
                    // pinned to a fixed height.
                    AspectRatio(
                      aspectRatio: LibraryItemCard.thumbnailAspectRatio,
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                        //  final dpr = MediaQuery.of(context).devicePixelRatio;
                        //  final logicalWidth = constraints.maxWidth;
                       //   final logicalHeight = constraints.maxHeight;
                        //  final physicalWidth = logicalWidth * dpr;
                         // final physicalHeight = logicalHeight * dpr;
                          //
                          // debugPrint(
                          //   '📐 Thumbnail box -> '
                          //       'logical: ${logicalWidth.toStringAsFixed(1)} x ${logicalHeight.toStringAsFixed(1)} px, '
                          //       'physical: ${physicalWidth.toStringAsFixed(1)} x ${physicalHeight.toStringAsFixed(1)} px '
                          //       '(dpr: $dpr)',
                          // );

                          return ClipRRect(
                            borderRadius: BorderRadius.circular(radiusInput),
                            child: isLoading
                                ? Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [blue100, blue50]),
                              ),
                            )
                                : _thumbnail(context, learningObject),
                          );
                        },
                      ),
                    ),
                    // Type icon badge (2D, 3D, etc.) – bottom-right of thumbnail
                    if (!isLoading && _typeIconUrl(learningObject) != null)
                      Positioned(
                        bottom: 7,
                        right: 7,
                        child: BlurContainer(
                          borderRadius: edge*0.5,
                          child: Container(
                            padding: EdgeInsets.all(edge * 0.3),
                            color: whiteColor.withValues(alpha: 0.75),
                            child: SafeImageWidget(
                              imageUrl: _typeIconUrl(learningObject)!,
                              width: 20,
                              height: 20,
                              fallbackWidget: SizedBox(width: 20, height: 20),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                SizedBox(height: edge * 0.35),

                // Expanded, so this text block is handed the cell's remaining
                // height as a bounded constraint. A plain child of a Column
                // receives maxHeight: Infinity, and the Flexible children below
                // cannot flex against an unbounded budget — that fails layout
                // outright rather than merely overflowing.
                Expanded(
                  child: Directionality(
                    textDirection: widget.learningObject.lang=='ar'?TextDirection.rtl:TextDirection.ltr,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Subject name + 3-dots menu on the same row
                        Row(
                          children: [
                            Expanded(
                              child: TitleText(
                                text: learningObject.subjectName ?? "",
                                fontSize: 14,
                                align: .start,
                                color: (learningObject.subjectSecondColorCode ?? '999BAD').hexToColor(),
                              ),
                            ),
                            PressScale(
                              onTap: isLoading ? null : _openMenu,
                              child: Padding(
                                padding: EdgeInsets.all(4),
                                child: SvgPicture.asset(
                                  Assets.svgsDottedMenu,
                                  width: 18,
                                  colorFilter: ColorFilter.mode(
                                    (learningObject.subjectSecondColorCode ?? '999BAD').hexToColor(),
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: edge * 0.2,width: width.w,),
                        // Flexible, not fixed: the grid hands each cell a height
                        // derived from an arithmetic mirror of this layout, and
                        // any drift in that formula used to become a hard
                        // RenderFlex overflow. Loose flex keeps the natural size
                        // whenever it fits and clamps it when it does not, so a
                        // mis-reservation degrades to ellipsised text instead.
                        Flexible(
                          child: SubTitleText(
                            text: learningObject.nodeName ?? "",
                            fontSize: 11,
                            color: blackColor.withValues(alpha: 0.3),
                            maxLines: 2,
                            textOverflow: TextOverflow.ellipsis,
                            align: TextAlign.start,
                          ),
                        ),
                        SizedBox(height: edge * 0.1),
                        Flexible(
                          child: SizedBox(
                            height: LibraryItemCard.nameBoxHeight,
                            child: SubTitleText(
                              text: learningObject.name ?? "",
                              fontSize: 14,
                              maxLines: 2,
                              color: blue800,
                              align: TextAlign.start,
                              textOverflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          if (_isOpening)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: whiteColor.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(radiusInput),
                ),
                child: Center(child: Loader(color: mainBlueColor)),
              ),
            ),
        ],
      ),
    );
  }

  /// Returns the best available type icon URL for this learning object.
  /// Prefers the `type.icon` (same icons the filter chips show), falls back to
  /// the top-level `typeIcon` field.
  String? _typeIconUrl(LearningObjectModel lo) {
    final url = lo.type?.icon ?? lo.typeIcon;
    return (url != null && url.isNotEmpty) ? url : null;
  }

  /// The thumbnail image. The box uses [thumbnailAspectRatio] (3:2) to match the
  /// fixed 1500x1000 images, so `cover` fills it exactly with no cropping or
  /// letterboxing.
  Widget _thumbnail(BuildContext context, LearningObjectModel learningObject) {
    return CachedNetworkImage(
      imageUrl: learningObject.thumbnail ?? '',
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      filterQuality: FilterQuality.high,
      placeholder: (context, url) => Container(color: blue50),
      errorWidget: (context, url, error) =>
          SvgPicture.asset(Assets.svgsDefaultIcon, fit: BoxFit.cover),
    );
  }
}
