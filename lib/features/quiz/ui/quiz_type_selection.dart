            import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/helpers/extensions.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/features/quiz/logic/quiz_cubit.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/dimensions_constants.dart';
import '../../../core/theming/managers/color_manager.dart';
import '../../../core/theming/widgets/drag_handle.dart';
import '../../../core/theming/widgets/title_text.dart';
import '../logic/quiz_states.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

Future<bool?> showQuizTypeSelection({required String loId,required BuildContext context}) async {
  final cubit=context.read<QuizCubit>()..getQuiz(loId);
 return await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (_) {
      return Container(
        padding: EdgeInsets.only(right: edge, left: edge, bottom: edge),
        width: width.w,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: edge * 0.2),
            DragHandle(),
            SizedBox(height: edge * 0.6),
            TitleText(
              text: "select_evaluation_system".tr(),
              color: blue800,
              fontSize: 18,
            ),
            SizedBox(height: edge),
            PressScale(
              onTap: () {
                if (cubit.quizDuration == 0) return;
                context.pop(false);
              },
              child: Container(
                padding: EdgeInsets.all(edge),
                // height: 80,
                decoration: BoxDecoration(
                  borderRadius: .circular(radiusInput),
                  color: blue50,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            children: [
                              TitleText(
                                text: "instant_answers_title".tr(),
                                color: mainBlueColor,
                                fontSize: 16,
                                align: .start,
                              ),
                              SizedBox(width: 8),
                              Container(
                                padding: .symmetric(
                                  vertical: 6,
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: .circular(keyboardRadius),
                                  color: blue0,
                                ),
                                alignment: .center,
                                child: Row(
                                  children: [
                                    BlocBuilder<QuizCubit, QuizStates>(
                                      builder: (context, state) {
                                        return Skeletonizer(
                                          enabled: state is LoadingQuiz,
                                          child: SubTitleText(
                                            text: (cubit.quizDuration).toHMS(),
                                            color: mainBlueColor,
                                            fontSize: 16,
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(width: 4,),
                                    SvgPicture.asset(Assets.svgsTime),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          SubTitleText(
                            text: "instant_answers_desc".tr(),
                            fontSize: 14,
                            align: .start,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward, color: mainBlueColor, size: 20),
                  ],
                ),
              ),
            ),
            SizedBox(height: edge),
            PressScale(
              onTap: () {
                if (cubit.quizDuration == 0) return;
                context.pop(true);
              },
              child: Container(
                padding: EdgeInsets.all(edge),
                // height: 80,
                decoration: BoxDecoration(
                  borderRadius: .circular(radiusInput),
                  color: blue50,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Row(
                            children: [
                              TitleText(
                                text: "answers_after_finish_title".tr(),
                                color: mainBlueColor,
                                fontSize: 16,
                              ),
                              SizedBox(width: 8),
                              Container(
                                padding: .symmetric(
                                  vertical: 6,
                                  horizontal: 12,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: .circular(keyboardRadius),
                                  color: blue0,
                                ),
                                alignment: .center,
                                child: Row(
                                  children: [
                                    BlocBuilder<QuizCubit, QuizStates>(
                                      builder: (context, state) {
                                        return Skeletonizer(
                                          enabled: state is LoadingQuiz,
                                          child: SubTitleText(
                                            text: (cubit.quizDuration).toHMS(),
                                            color: mainBlueColor,
                                            fontSize: 16,
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(width: 4,),
                                    SvgPicture.asset(Assets.svgsTime),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                          SubTitleText(
                            text: "answers_after_finish_desc".tr(),
                            fontSize: 14,
                            align: .start,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward, color: mainBlueColor, size: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
