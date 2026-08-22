import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/learn_object_and_points_handle/open_learning_object.dart';
import '../../../../core/theming/widgets/loader.dart' show Loader;
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../lesson_contents/data/models/lesson_contents_response.dart';
import '../../../../core/helpers/time_helper.dart';
import '../../logic/general_analytics_cubit.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class ActivityItem extends StatefulWidget {
  final LearningObjectModel item;
  final bool isRTL;
  //final GlobalKey pointsContainerKey;
 // final void Function(int earnedPoints)? onClaimPoints;

  const ActivityItem({
    super.key,
    required this.item,
    required this.isRTL,
   // required this.pointsContainerKey,
    //this.onClaimPoints,
  });

  @override
  State<ActivityItem> createState() => _ActivityItemState();
}

class _ActivityItemState extends State<ActivityItem> {
  bool _isOpening = false;

  /// Re-fetches the full learning object by id before navigating so the player
  /// gets complete data (chapters, seek settings, resume position) that the
  /// recent-activities list payload may omit.
  Future<void> _openItem() async {
    if (_isOpening) return;
    final id = widget.item.id;
    if (id == null || id.isEmpty) return;

    setState(() => _isOpening = true);
    final lo = await context.read<GeneralAnalyticsCubit>().getLoData(id);
    if (!mounted) return;
    setState(() => _isOpening = false);

    if (lo == null) {
      context.showErrorToast("unexpected_error".tr());
      return;
    }
    openLearningObject(context: context, learningObject: lo,);
  }

  @override
  Widget build(BuildContext context) {
    final bool isComplete = widget.item.isComplete ?? false;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SubTitleText(
              text: widget.item.formattedLastAccessedAt ?? '',
              color: blue500,
              fontSize: 12,
            ),
            SubTitleText(
              text: TimeHelper.formatDuration(widget.item.lastPositionSeconds, context),
              color: blue500,
              fontSize: 12,
            ),
          ],
        ),
        PressScale(

          onTap:()=>_openItem(),
          child: Stack(
            children: [
              Container(
            width: double.infinity,
            height: 65,
            margin: EdgeInsets.symmetric(vertical: edge / 4),
            decoration: BoxDecoration(
              color: isComplete ? mainGreenColor : blue100,
              borderRadius: BorderRadius.circular(radiusInput),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(width: edge / 4),
                SizedBox(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      isComplete
                          ? Icon(
                              Icons.check_circle,
                              color: whiteColor,
                              size: 20,
                            )
                          : Icon(
                              Icons.check_circle_outlined,
                              color: blue300,
                              size: 20,
                            ),
                      SizedBox(height: 1),
                      if (widget.item.userDegree != null && isComplete)
                        SubTitleText(
                          text:
                              "${widget.item.userDegree}/${widget.item.maxDegree}",
                          color: whiteColor,
                          fontSize: 12,
                        )
                      else
                        SubTitleText(
                          text: "${widget.item.maxDegree}",
                          color: blue300,
                          fontSize: 12,
                        ),
                    ],
                  ),
                ),
                SizedBox(width: edge / 8),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: edge / 2),

                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitleText(
                                text:
                                    '  ${widget.item.subjectName ?? ''} • ${widget.item.grade?.name ?? ''}',
                                color: hexToColor(
                                  widget.item.subjectSecondColorCode ??
                                      defaultColor,
                                ),
                                fontSize: 12,
                              ),
                              SizedBox(height: edge * 0.4),
                              Row(
                                children: [
                                  if (widget.item.typeIcon != null)
                                    SvgPicture.network(
                                      widget.item.typeIcon!,
                                      width: 24,
                                      errorBuilder: (_, _, _) => Icon(
                                        Icons.play_circle_outline,
                                        color: blue300,
                                      ),
                                    ),
                                  SizedBox(width: edge * 0.7),
                                  Expanded(
                                    child: SubTitleText(
                                      text: widget.item.name ?? '',
                                      color: blue800,
                                      fontSize: 16,
                                      align: TextAlign.start,
                                      textOverflow: .ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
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
        ),
        SizedBox(height: edge * 0.7),
      ],
    );
  }

  Color hexToColor(String hexColor) {
    hexColor = hexColor.replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor'; // Add alpha if not present
    }
    return Color(int.parse(hexColor, radix: 16));
  }

}
