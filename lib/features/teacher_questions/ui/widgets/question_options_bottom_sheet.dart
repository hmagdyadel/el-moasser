import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/drag_handle.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../data/models/teacher_question_model.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Future<String?> showQuestionOptionsSheet(BuildContext context, {required TeacherQuestionModel question}) {
  return showModalBottomSheet<String>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => _QuestionOptionBottomSheet(question: question),
  );
}

class _QuestionOptionBottomSheet extends StatefulWidget {
  final TeacherQuestionModel question;

  const _QuestionOptionBottomSheet({required this.question});

  @override
  State<_QuestionOptionBottomSheet> createState() => _QuestionOptionBottomSheetState();
}

class _QuestionOptionBottomSheetState extends State<_QuestionOptionBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: ClipRRect(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(radius * 1.5), topRight: Radius.circular(radius * 1.5)),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: edge),
          color: whiteColor,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DragHandle(),
              SizedBox(height: edge * 0.6, width: width.w),

              PressScale(
                onTap: () {
                  context.pop("edit");
                },
                child: Container(
                  width: width.w,
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(Assets.svgsPin2, colorFilter: .mode(blue800, .srcIn)),
                      SizedBox(width: 8),
                      SubTitleText(text: "edit_question".tr())
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 0.4),
              PressScale(
                onTap: () {
                  context.pop("copy");
                },
                child: Container(
                  width: width.w,
                  padding: EdgeInsets.all(edge * 0.8),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(Assets.svgsCopyIcon, colorFilter: .mode(blue800, .srcIn)),
                      SizedBox(width: 8),
                      SubTitleText(text: "duplicate_question".tr())
                    ],
                  ),
                ),
              ),
              SizedBox(height: edge * 0.4),

              PressScale(
                onTap: () {
                  //context.read<AddQuestionCubit>().deleteQuestion(id: widget.question.id!);
                  context.pop("delete");
                },
                child: Container(
                  width: width.w,
                  padding: EdgeInsets.all(edge * 0.8),
                  alignment: .center,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(radiusInput), color: blue50),
                  child:
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SvgPicture.asset(Assets.svgsDeleteIcon, colorFilter: .mode(mainRedColor, .srcIn)),
                      SizedBox(width: 8),
                      SubTitleText(text: "delete_question".tr(),color: mainRedColor,)
                    ],
                  ),
                ),
              ),


              SizedBox(height: edge * 2),
            ],
          ),
        ),
      ),
    );
  }
}
