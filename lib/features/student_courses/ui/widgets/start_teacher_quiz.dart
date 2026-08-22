import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/helpers/time_helper.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../quiz/data/models/course_exam_response.dart';

Future<bool?> showTeacherQuizBottomSheet({required CourseQuizModel quiz,required BuildContext context})async {
//  final cubit=context.read<QuizCubit>()..startQuizForCourse(quiz.courseQuizId!);
  return await showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => TeacherQuizDescription(quiz: quiz,)
  );
}
class TeacherQuizDescription extends StatelessWidget {
  const TeacherQuizDescription({super.key,required this.quiz,});
  final CourseQuizModel quiz;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(radius * 1.5),
        topRight: Radius.circular(radius * 1.5),
      ),
      child: Container(
        padding: EdgeInsets.all( edge,),
        color: whiteColor,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            XButton(onTap: ()=>context.pop()),
            SizedBox(height: edge * 0.7),
            Row(
              children: [
                TitleText(text: "start_exam".tr(), color: mainBlueColor, fontSize: 18),
                SizedBox(width: 8,),
                Container(
                  alignment: .center,
                  padding: .symmetric(horizontal: 8,vertical: 4),
                  decoration: BoxDecoration(
                    color: blue100,
                    borderRadius: .circular(60)
                  ),
                  child: Row(
                    mainAxisAlignment: .center,crossAxisAlignment: .center,
                    children: [
                      SubTitleText(text:TimeHelper().formatMinutes(quiz.totalDuration??0),color: mainBlueColor,fontSize: 12,),
                      SizedBox(width: 4,),
                      SvgPicture.asset(Assets.svgsTime)
                    ],
                  ),
                )

              ],
            ),
            SizedBox(height: edge * 0.5),
            TitleText(text: quiz.quizName??"", color: mode800, fontSize: 18),
            SizedBox(height: edge * 0.5),

            if(quiz.description!=null)
            ...[SubTitleText(text:  quiz.description??"", color: blue800, fontSize: 16,align: .start,),

              SizedBox(height: edge * 0.5),],
            
            Row(
              crossAxisAlignment: .start ,
              children: [
                SvgPicture.asset(Assets.svgsInfo,colorFilter: .mode(mainOrangeColor, .srcIn),),
                SizedBox(width: edge * 0.5),
               Expanded(child:  SubTitleText(text:"start_exam_hint".tr(), color: mainOrangeColor, fontSize: 14,align: .start,),)

              ],
            ),
            SizedBox(height: edge),
            Row(
              children: [
                Expanded(child: GoButton(fun: ()=>context.pop(true), titleKey: "start".tr())),
                SizedBox(width: edge/2,),
                Expanded(child: GoButton(fun: ()=>context.pop(false), btColor: secBlueColor,textColor: mainBlueColor,titleKey: "back".tr())),
              ],
            ),
            SizedBox(height: edge),


          ],
        ),
      ),
    );
  }
}
