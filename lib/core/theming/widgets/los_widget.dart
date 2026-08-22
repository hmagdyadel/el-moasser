import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/learning_object_info.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:el_moasser_app/core/helpers/user_utilities.dart';
import '../../../features/lesson_contents/data/models/lesson_contents_response.dart';
import '../../../features/lesson_contents/logic/lesson_contents_cubit.dart';
import '../../../features/teacher_courses/ui/screens/teacher_courses_sheet.dart';
import '../../../generated/assets.dart';
import '../../constants/app_enums.dart';
import '../../constants/dimensions_constants.dart';
import '../../helpers/device_utilities.dart';
import '../managers/color_manager.dart';
import 'learn_object_and_points_handle/open_learning_object.dart';
import 'share_and_rate_bottom_sheet.dart';
import 'subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class LosWidget extends StatefulWidget {
  const LosWidget({
    this.losModel,
    this.isFromProgress = false,
    this.isFromChat = false,
  //  required this.isRtl,

    super.key,
  });

  final LearningObjectModel? losModel;
  final bool isFromProgress;
  //final bool isRtl;
  final bool isFromChat;

  @override
  State<LosWidget> createState() => _LosWidgetState();
}

class _LosWidgetState extends State<LosWidget> {
  late bool _isBookmarked;

  @override
  void initState() {
    super.initState();
    _isBookmarked = widget.losModel?.isBookmarked ?? false;
  }

  Future<void> _toggleBookmark() async {
    final previous = _isBookmarked;
    final willBookmark = !_isBookmarked;


    setState(() => _isBookmarked = !_isBookmarked); // optimistic toggle

    final success = await context.read<LessonContentsCubit>().bookmarkItem(
      widget.losModel?.id ?? '',
    );
    if (success&& mounted) {
      context.showSuccessToast(willBookmark ? 'item_bookmarked'.tr() : 'item_unbookmarked'.tr(),);
    }

    if (!success && mounted) {
      setState(() => _isBookmarked = previous);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isComplete = widget.losModel?.status?.toLowerCase() == 'completed';
    return PressScale(
      onTap: ()=>openLearningObject(
        context: context,
        learningObject: widget.losModel,
        isFromProgress: widget.isFromProgress,
       // isRTL: widget.isRtl
      ),
      child: Container(
        width: width.w,
        height: 62,
        margin: EdgeInsets.symmetric(vertical: edge / 4),
        decoration: BoxDecoration(
          color: getStateColor(widget.losModel?.status ?? ""),
          borderRadius: BorderRadius.circular(radiusInput),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if(!widget.isFromChat)
           ...[
             SizedBox(width: edge / 4),
             SizedBox(
               width: DeviceUtilities().isTablet(context) ? 50.w : 40.w,
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   isComplete
                       ? Icon(Icons.check_circle, color: whiteColor, size: 20)
                       : Icon(
                     Icons.check_circle_outlined,
                     color: blue300,
                     size: 20,
                   ),
                   SizedBox(height: 1),
                   if (widget.losModel?.userDegree != null && isComplete)
                     SubTitleText(
                       text:
                       "${widget.losModel?.userDegree}/${widget.losModel?.maxDegree}",
                       color: whiteColor,
                       fontSize: 10,
                     )
                   else
                     SubTitleText(
                       text: "${widget.losModel?.maxDegree}",
                       color: blue300,
                       fontSize: 10,

                     ),
                 ],
               ),
             ),
             SizedBox(width: edge / 8),
           ],
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: blue50,
                  borderRadius: BorderRadius.circular(radiusInput),
                ),
                child: Row(
                  children: [
                    SizedBox(width: edge / 2),
                    if (widget.losModel?.type?.icon != null && widget.losModel!.type!.icon!.isNotEmpty)
                      SvgPicture.network(
                        widget.losModel?.type?.icon ?? '',
                        width: 24,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(Icons.error, color: blue300);
                        },
                      ),
                    SizedBox(width: edge / 2),

                    Expanded(
                      child: SubTitleText(
                        text: widget.losModel?.name ?? "",
                        color: blue800,
                        fontSize: 13,
                        align: TextAlign.start,
                        textOverflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if(!widget.isFromChat)
                      ...[

                        if (
                        UserUtilities().userDataForActiveAccount?.userType !=
                            UserTypeEnum.parent.name)
                          if (widget.losModel?.accessLevel != AccessLevelEnum.paid.value) ...[
                            PressScale(
                              onTap: _toggleBookmark,
                              child: SvgPicture.asset(
                                Assets.svgsBookmarkS,
                                colorFilter: ColorFilter.mode(
                                  _isBookmarked ? mainOrangeColor : blue200,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                            SizedBox(width: edge / 2),
                            PressScale(
                              onTap: () async{
                                String? res=await  showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  builder: (context) => ShareAndRateBottomSheet(
                                    losModel: widget.losModel,
                                  ),
                                );
                                if(res==null||!context.mounted)return;
                                if(res=='info'){
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) {
                                      return SingleChildScrollView(
                                        child: Wrap(
                                          children: [
                                            LearningObjectInfo(
                                              losModel: widget.losModel,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                }
                                else if(res=='courseShare')
                                {
                                  showModalBottomSheet(
                                    context: context,
                                    isScrollControlled: true,
                                    backgroundColor: Colors.transparent,
                                    builder: (context) {
                                      return  TeacherCoursesSheets(lo: widget.losModel!,);
                                    },
                                  );
                                }
                              },
                              child: Icon(Icons.more_vert_sharp, color: blue200),
                            ),
                          ] else ...[
                            SvgPicture.asset(Assets.svgsLock)
                          ],
                        SizedBox(width: edge / 2),
                      ]

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color getStateColor(String state) {
    final currentCase = state.toLowerCase();
    switch (currentCase) {
      case 'completed':
        return mainGreenColor;
      case 'skipped':
        return mainOrangeColor;
      default:
        return blue100;
    }
  }
}
