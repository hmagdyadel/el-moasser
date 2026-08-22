import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/inner_app_bar.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/features/teacher_questions/ui/teacher_questions_list_widget.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/helpers/extensions.dart';
import '../../../core/routing/routes.dart';
import '../logic/teacher_questions_cubit.dart';

class TeacherQuestions extends StatelessWidget {
  const TeacherQuestions({super.key,this.forSelect});
  final bool? forSelect;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:forSelect == true
          ? null: InnerAppBar(
        backGroundColor: whiteColor,
        x: false,
        backBt: true,
        title: "my_questions".tr(),
        actions: [
          GoButton(
            fun: () async {
              final result = await context.pushNamed(Routes.addQuestion);
              if (result == true) {
                if (context.mounted) {
                  context.read<TeacherQuestionsCubit>().getTeacherQuestions();
                }
              }
            },
            titleKey: "add".tr(),
            w: 80.w,
            hi: 32,
            btColor: secBlueColor,
            textColor: mainBlueColor,
            fontSize: 14,
            icon: Icon(Icons.add, size: 18, color: mainBlueColor),
          ),
          SizedBox(width: edge),
        ],
      ),
      body: Padding(
        padding: .symmetric(horizontal: edge,vertical: forSelect== true?0:edge),
        child: Column(
          crossAxisAlignment: .start,
          children: [
            InputText(
              borderColor: blue50,
              fillColor: blue50,
              hint: "search_questions".tr(),
              prefixIcon: SizedBox(
                height: 8,
                width: 8,
                child: Center(child: SvgPicture.asset(Assets.svgsSearch, colorFilter: .mode(mainBlueColor, .srcIn))),
              ),
              onChanged: (val) {
                context.read<TeacherQuestionsCubit>().searchQuestions(val);
              },
            ),
            SizedBox(height: edge),
            Expanded(
              child: TeacherQuestionsListWidget(forSelect: forSelect,),
            ),
          ],
        ),
      ),
    );
  }
}
