
import 'package:el_moasser_app/core/helpers/device_utilities.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../features/landing/ui/widgets/qr_code_dialog_box.dart';
import '../../../features/subject_tree/data/models/subject_tree_response.dart';
import '../../constants/app_enums.dart';
import '../../constants/dimensions_constants.dart';
import '../../helpers/user_utilities.dart';
import '../../routing/routes.dart';
import '../managers/color_manager.dart';
import 'login_bottom_sheet.dart';
import 'staggered_reveal.dart';
import 'subtitle_text.dart';
import 'title_text.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class IndexNestedWidget extends StatefulWidget {
  const IndexNestedWidget({required this.title, required this.subtitle, required this.lessons, required this.isRTL, super.key, required this.isFree, required this.maxDegree, required this.studentDegree, required this.showProgress, this.isCompleted = false});

  final String title;
  final String subtitle;
  final bool isFree;
  final bool isCompleted;
  final bool showProgress;
  final List<SubjectsTreeData> lessons;
  final bool isRTL;
  final int maxDegree;
  final int studentDegree;

  @override
  State<IndexNestedWidget> createState() => _IndexNestedWidgetState();
}

class _IndexNestedWidgetState extends State<IndexNestedWidget> with TickerProviderStateMixin {
  bool isOpen = false;

  /// Bumped on every open so the reveal animations get fresh keys and replay.
  int _openCycle = 0;

  @override
  Widget build(BuildContext context) {

    return PressScale(
      onTap: () {
        setState(() {
          isOpen = !isOpen;
          if (isOpen) _openCycle++;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: edge * 0.75),
            decoration: BoxDecoration(
              color: blue50,
              borderRadius: BorderRadius.circular(radiusInput),
              border: widget.isCompleted ? Border.all(color: mainGreenColor) : null,
            ),
            child: Row(
              children: [
                SizedBox(width: edge * 1.25),
                SizedBox(
                  width: 20,
                  // Rotates between the two states instead of swapping the
                  // asset outright, so the chevron turns with the expansion.
                  child: AnimatedRotation(
                    // The base chevron points left in RTL and right in LTR, so
                    // each has to turn the opposite way to end up pointing down.
                    turns: isOpen ? (widget.isRTL ? -0.25 : 0.25) : 0,
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                    child: Transform.rotate(
                      angle: widget.isRTL ? 0 : 3.14,
                      child: SvgPicture.asset(Assets.svgsArrowLeft),
                    ),
                  ),
                ),
                SizedBox(width: edge),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TitleText(text: widget.title, align: TextAlign.start, fontSize: 16, color: widget.isCompleted ? mainGreenColor : blue800),
                            SizedBox(height: 0.25 * edge),
                            SubTitleText(
                              text: widget.subtitle,
                              align: TextAlign.start,
                              color: widget.isCompleted ? mainGreenColor : blue800,
                              fontSize: 16,
                              // maxLine: 2,
                            ),
                          ],
                        ),
                      ),

                      if (!widget.isFree) SvgPicture.asset(Assets.svgsLock),
                    ],
                  ),
                ),
                SizedBox(width: edge * 1.25),
              ],
            ),
          ),
          SizedBox(height: edge / 2),
          AnimatedSize(
            // Quicker than the old 400ms: the rows now cascade in on their own,
            // so the container only needs to get out of their way.
            duration: Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,

            alignment: Alignment.topCenter, // Ensures expansion grows from top
            child: isOpen
                ? Padding(
                    padding: EdgeInsets.symmetric(vertical: 5, horizontal: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: widget.lessons.asMap().entries.map((entry) {
                        final index = entry.key;
                        final lesson = entry.value;
                        bool isLast = lesson.id == widget.lessons.last.id;
                        double totalHeigh=100;
                     //   double totalHeigh=(isLast ? 75: 95);
                        return StaggeredReveal(
                          // Keyed by the open cycle so collapsing and reopening
                          // replays the cascade instead of reusing finished
                          // controllers that would show the rows already in
                          // place.
                          key: ValueKey('${_openCycle}_${lesson.id}'),
                          index: index,
                          child: Container(
                          constraints: BoxConstraints(
                              minHeight:totalHeigh ,),
                          child: IntrinsicHeight(
                            child: InkWell(
                              onTap: () {
                                if (lesson.accessLevel != AccessLevelEnum.paid.value) {
                                  context.pushNamed(
                                    Routes.lessonContentScreen,
                                    arguments: {
                                      'lesson': lesson,
                                      'isFromProgress': widget.showProgress,
                                      'isRTL':widget.isRTL
                                    },
                                  );
                                } else {
                                  if (UserUtilities().isAuthenticated) {
                                    showModalBottomSheet(
                                      context: context,
                                      isScrollControlled: true,
                                      isDismissible: false,
                                      backgroundColor: Colors.transparent,
                                      builder: (_) {
                                        return Container(
                                          decoration: const BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                                          ),
                                          child: const QrCodeDialogBox(),
                                        );
                                      },
                                    );
                                  } else {
                                    loginBottomSheet(context);
                                  }
                                }
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: .center,
                                children: [
                                  SizedBox(
                                    width: 80,height: totalHeigh,
                                    child: Stack(
                                      alignment: Alignment.topCenter,
                                      children: [
                                        // Connecting Line
                                       // if (!isLast)
                                          //Positioned(top: 200, bottom: 0, child: Container(width: 2, color: (lesson.isCompleted ?? false) ? mainGreenColor : blue50,height: 200,)),
                                        if (!isLast)
                                          Container(width: 2,color: getDashColor(lesson.isCompleted??false),height: totalHeigh,),
                                        // Lesson Icon Box
                                        Container(
                                          width: DeviceUtilities().isTablet(context) ? 80 : 65,
                                          height: DeviceUtilities().isTablet(context) ? 80 : 65,
                                          //margin: .only(top: widget.showProgress ? 10.h : 0),
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(13),
                                            color: blue50,
                                            border: Border.all(color: (lesson.isCompleted ?? false) ? mainGreenColor : blue50, width: 2),
                                          ),
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                if(lesson.label==null&&lesson.number==null)
                                                  ...[
                                                    SubTitleText(text: widget.isRTL ? "الدرس" : "Lesson", fontSize: 14, color: getTextColor(lesson.isCompleted??false)),
                                                    TitleText(text: lesson.index.toString(), fontSize: 24, color: getTextColor(lesson.isCompleted??false))
                                                  ]
                                                else

                                                  ...[
                                                    SubTitleText(text: lesson.label.toString(), fontSize: 14, color: getTextColor(lesson.isCompleted??false)),
                                                    TitleText(text: lesson.number.toString(), fontSize: 24, color: getTextColor(lesson.isCompleted??false)),
                                                  ]

                                              ],
                                            ),
                                          ),
                                        ),
                                        // Completion Badge
                                        if (lesson.isCompleted ?? false)
                                          Positioned(
                                            top: 55,
                                            child: Container(
                                              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                              decoration: BoxDecoration(color: mainGreenColor, borderRadius: BorderRadius.circular(20)),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  Icon(Icons.check_circle, color: whiteColor, size: 14),
                                                  SizedBox(width: 4),
                                                  Text("${lesson.totalMaxDegree ?? 0}/${lesson.totalUserDegree ?? 0}", style: TextStyle(color: whiteColor, fontSize: 12)),
                                                ],
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(width: edge * 0.75),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start, // Align to top
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        Container(
                                          constraints: BoxConstraints(minHeight: 65),
                                          alignment: AlignmentDirectional.centerStart,
                                          child: SubTitleText(text: lesson.name!, fontSize: 16, color: blue800, align: TextAlign.start),
                                        ),
                                        if (widget.showProgress)
                                          Row(
                                            children: [
                                              Expanded(
                                                child: LinearProgressIndicator(
                                                  value: ((lesson.totalMaxDegree ?? 0) > 0) ? (lesson.totalUserDegree ?? 0) / (lesson.totalMaxDegree ?? 1) : 0, 
                                                  valueColor: AlwaysStoppedAnimation<Color>((lesson.isCompleted ?? false) ? mainGreenColor : mainBlueColor), 
                                                  backgroundColor: blue100
                                                ),
                                              ),
                                              SizedBox(width: 8),
                                              TitleText(text: "${lesson.totalUserDegree ?? 0}/", color: (lesson.isCompleted ?? false) ? mainGreenColor : mainBlueColor),
                                              TitleText(text: (lesson.totalMaxDegree ?? 0).toString(), color: (lesson.isCompleted ?? false) ? mainGreenColor : blue500, fontSize: 16),
                                            ],
                                          ),
                                      ],
                                    ),
                                  ),
                                  if (!widget.showProgress)
                                    if (lesson.accessLevel == AccessLevelEnum.paid.value) ...[
                                      SizedBox(width: edge * 0.4),
                                      Container(
                                        width: 25,
                                        height: 25,
                                        margin: .only(top: edge),
                                        child: SvgPicture.asset(Assets.svgsLock),
                                      ),
                                      SizedBox(width: edge * 0.4),
                                    ],
                                ],
                              ),
                            ),
                          ),
                        ),
                        );
                      }).toList(),
                    ),
                  )
                : SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
  Color getTextColor(bool isComplete){
    switch(UserUtilities().userDataForActiveAccount?.userType){
      case 'teacher':
        return mainBlueColor;
      default:
        return isComplete? mainGreenColor : mainBlueColor;
    }
  }
  Color getDashColor(bool isComplete){
    switch(UserUtilities().userDataForActiveAccount?.userType){
      case 'teacher':
        return blue200;
      default:
        return isComplete? mainGreenColor : blue50;
    }
  }
}
