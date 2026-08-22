import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/theming/managers/color_manager.dart';
import 'package:el_moasser_app/core/theming/widgets/input_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../logic/teacher_questions_cubit.dart';
import 'gps_questions_list_widget.dart';

class GpsQuestions extends StatelessWidget {
  const GpsQuestions({super.key,required this.subjectId,required this.treesIds});
  final String subjectId;
  final List<String> treesIds;
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Padding(
        padding: .symmetric(horizontal: edge,),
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
              child: GPSQuestionsListWidget(subjectId: subjectId,treesIds: treesIds,),
            ),
          ],
        ),
      ),
    );
  }
}
