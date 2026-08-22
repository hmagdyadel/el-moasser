import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/learn_object_and_points_handle/open_learning_object.dart';
import '../../../../core/theming/widgets/loader.dart';
import '../../../../core/theming/widgets/press_scale.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../data/model/channel_response.dart';
import '../../logic/channel_cubit.dart';

class SharedLo extends StatefulWidget {
  final MessageModel message;
  final int totalCourseCount;
  final bool isStudent;

  const SharedLo({super.key, required this.message,required this.totalCourseCount, this.isStudent = false});

  @override
  State<SharedLo> createState() => _SharedLoState();
}

class _SharedLoState extends State<SharedLo> {
  bool _isOpening = false;

  /// Re-fetches the full learning object by id before navigating so the player
  /// gets complete data (chapters, seek settings, resume position) that the
  /// channel message payload omits — same pattern the library card uses.
  Future<void> _openLo() async {
    if (_isOpening) return;
    final id = widget.message.learningObject?.id;
    if (id == null || id.isEmpty) {
      context.showErrorToast("unexpected_error".tr());
      return;
    }

    setState(() => _isOpening = true);
    final lo = await context.read<ChannelCubit>().getLoData(id);
    if (!mounted) return;
    setState(() => _isOpening = false);

    if (lo == null) {
      context.showErrorToast("unexpected_error".tr());
      return;
    }

    await openLearningObject(
      context: context,
      learningObject: lo,
      //isRTL: lo.lang == 'ar',
    );
  }

  @override
  Widget build(BuildContext context) {
    final losModel = widget.message.learningObject;
    return PressScale(
      onTap: _openLo,
      child: Stack(
        children: [
          Container(
           // padding: EdgeInsets.all(edge / 2),
            decoration: BoxDecoration(
              color: blue50,
              borderRadius: BorderRadius.circular(radiusInput),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: .all(edge),
                  decoration: BoxDecoration(
                    color: blue100,
                    borderRadius: .only(
                      topLeft: .circular(radiusInput),
                      topRight: .circular(radiusInput),
                    )
                  ),
                  child: Row(
                    children: [
                      if (losModel?.type?.icon != null && losModel!.type!.icon!.isNotEmpty)
                        SvgPicture.network(
                          losModel.type!.icon! ,
                          width: 24,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(Icons.error, color: blue300);
                          },
                        ),
                      SizedBox(width: edge / 2),

                      Expanded(
                        child: SubTitleText(
                          text: losModel?.name ?? "",
                          color: blue800,
                          fontSize: 16,
                          align: TextAlign.start,
                          textOverflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  )
                ),
                SizedBox(height: edge / 2),
                Row(
                  children: [
                    SizedBox(width: edge),
                    if (!widget.isStudent) ...[
                      TitleText(
                        text: widget.message.totalSeenCount?.toString()??"0",
                        color: blue500,
                        fontSize: 16,
                      ),
                      SubTitleText(
                        text: "/${widget.totalCourseCount == 0 ? 1 : widget.totalCourseCount} ${"read_".tr()}",
                        color: blue500,
                        fontSize: 14,
                      ),
                    ],
                    Spacer(),
                    SubTitleText(
                      text: _formatDate(widget.message.createdAt),
                      color: blue500,
                      fontSize: 14,
                    ),
                    SizedBox(width: edge),

                  ],
                ),
                SizedBox(height: edge),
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

  String _formatDate(String? dateStr) {
    if (dateStr == null) return "";
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat.jm().format(date);
    } catch (e) {
      return "";
    }
  }
}
