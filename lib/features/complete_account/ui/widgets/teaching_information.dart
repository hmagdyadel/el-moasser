import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/empty_widget.dart';
import 'package:el_moasser_app/core/theming/widgets/go_button.dart';
import 'package:el_moasser_app/core/theming/widgets/subtitle_text.dart';
import 'package:el_moasser_app/generated/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../logic/teacher_subjects_cubit.dart';
import '../../logic/teacher_subjects_states.dart';
import 'add_subject_bottom_sheet.dart';
import 'package:el_moasser_app/core/theming/widgets/press_scale.dart';

class TeachingInformation extends StatelessWidget {
  const TeachingInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TeacherSubjectsCubit, TeacherSubjectsStates>(
      listener: (context, state) {
        state.whenOrNull(
          error: (message) {
            context.showErrorToast(message);
          },
          saved: (updateIndex) {
            context.showSuccessToast("saved_edit_success".tr());
          },
        );
      },
      builder: (context, state) {
        final cubit = context.read<TeacherSubjectsCubit>();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: TitleText(
                    text: "teaching_information".tr(),
                    fontSize: 16,
                    color: blue800,
                    align: TextAlign.start,
                  ),
                ),
                GoButton(
                  fun: () {
                    AddSubjectBottomSheet.show(context);
                  },
                  titleKey: "add_subject".tr(),
                  w: 110.w,
                  hi: 32,
                  btColor: secBlueColor,
                  fontSize: 14,
                  textColor: mainBlueColor,
                  icon: Icon(Icons.add, color: mainBlueColor),
                ),
              ],
            ),
            SubTitleText(text: "enter_subjects_and_grades_you_teach".tr()),
            SizedBox(height: edge),
            if (cubit.addedSubjects.isEmpty)
              Column(
                children:[
                  SizedBox(height: edge,),
                  EmptyWidget(
                    iconUrl: Assets.svgsEmptySubjects,
                    title: "no_subjects_added".tr(),
                    subtitle: "no_subjects_added_hint".tr(),
                    haveButton: false,
                  ),
                ]
              )
            else
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (_, index) {
                  final entry = cubit.addedSubjects[index];
                  return Container(
                    padding: EdgeInsets.all(edge),
                    decoration: BoxDecoration(
                      color: blue50,
                      borderRadius: BorderRadius.circular(radiusInput),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Color(0xff37A79E).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(radiusInput),
                          ),
                          child: Icon(
                            Icons.menu_book_rounded,
                            color: Color(0xff37A79E),
                            size: 24,
                          ),
                        ),
                        SizedBox(width: edge / 3),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TitleText(
                                text:
                                    entry.track.descriptions?.getNameByContext(
                                      context,
                                    ) ??
                                    "",
                                fontSize: 16,
                                color: Color(0xff37A79E),
                              ),
                              SizedBox(height: 4),
                              SubTitleText(
                                text:
                                    entry.stage.descriptions?.getNameByContext(
                                      context,
                                    ) ??
                                    "",
                                fontSize: 14,
                                color: blue500,
                              ),
                            ],
                          ),
                        ),
                        PressScale(
                          onTap: () => cubit.removeSubject(index),
                          child: SvgPicture.asset(Assets.svgsDeleteIcon2),
                        ),
                      ],
                    ),
                  );
                },
                separatorBuilder: (_, index) => SizedBox(height: edge / 2),
                itemCount: cubit.addedSubjects.length,
              ),
          ],
        );
      },
    );
  }
}
