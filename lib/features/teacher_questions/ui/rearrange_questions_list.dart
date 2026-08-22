import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/constants/dimensions_constants.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';

import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/go_button.dart';
import '../../../core/theming/widgets/inner_app_bar.dart';
import '../data/models/teacher_question_model.dart';
import '../logic/teacher_questions_cubit.dart';

import 'widgets/question_card.dart';

class RearrangeQuestionsList extends StatefulWidget {
  const RearrangeQuestionsList({super.key});

  @override
  State<RearrangeQuestionsList> createState() => _RearrangeQuestionsListState();
}

class _RearrangeQuestionsListState extends State<RearrangeQuestionsList> {
  late final TeacherQuestionsCubit cubit;
  List<TeacherQuestionModel> sortedList = [];
  @override
  void initState() {
    cubit = context.read<TeacherQuestionsCubit>();
    sortedList = [...cubit.selectedGpsQuestionsList, ...cubit.selectedTeacherQuestionsList]
      ..sort((a, b) => a.order.compareTo(b.order));

    // Assign an initial sequential order so questions show 1, 2, 3… on first
    // entry (the model defaults order to 0, so without this every card shows 0
    // until the user manually reorders).
    for (int i = 0; i < sortedList.length; i++) {
      sortedList[i].order = i + 1;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: InnerAppBar(backGroundColor: whiteColor, x: false, backBt: true, title: "exam_question_order".tr()),
      body: Padding(
        padding: .symmetric(horizontal: edge, vertical: edge / 2),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: .center,
              children: [
                SvgPicture.asset(Assets.svgsDragIcon),
                SizedBox(width: 6),
                Expanded(
                  child: SubTitleText(text: "reorder_questions_hint".tr(), align: .start, color: blue400),
                ),
              ],
            ),
            SizedBox(height: edge),
            Expanded(
              child: ReorderableListView.builder(
                // controller: _scrollController,
                itemCount: sortedList.length,
                buildDefaultDragHandles: true, // Set false if you use a custom drag handle
                onReorderItem: (oldIndex, newIndex) {
                  final item = sortedList.removeAt(oldIndex);
                  sortedList.insert(newIndex, item);

                  // Update the order field
                  for (int i = 0; i < sortedList.length; i++) {
                    sortedList[i].order = i + 1;
                  }

                  setState(() {});
                },
                itemBuilder: (context, index) {
                  return Padding(
                    key: ValueKey(sortedList[index].id), // Must be unique
                    padding: EdgeInsets.only(bottom: edge / 2),
                    child: QuestionCard(key: ValueKey(sortedList[index].id), question: sortedList[index], forSelect: false, isGps: true, forRearrange: true),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: .all(edge),
        child: GoButton(
          fun: () {
            context.pop();
          },
          titleKey: "select_questions".tr(),
        ),
      ),
    );
  }
}
