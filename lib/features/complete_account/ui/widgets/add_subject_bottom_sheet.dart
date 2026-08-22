import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/core/theming/widgets/x_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/bottom_sheet_button.dart';
import '../../../../core/theming/widgets/bottom_sheet_list.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../logic/teacher_subjects_cubit.dart';
import '../../logic/teacher_subjects_states.dart';

class AddSubjectBottomSheet extends StatelessWidget {
  const AddSubjectBottomSheet({super.key});

  static void show(BuildContext context) {
    final cubit = context.read<TeacherSubjectsCubit>();
    cubit.resetSelections();
    cubit.getStages();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(radiusInput)),
      ),
      builder: (_) {
        return BlocProvider.value(
          value: cubit,
          child: const AddSubjectBottomSheet(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TeacherSubjectsCubit, TeacherSubjectsStates>(
      builder: (context, state) {
        final cubit = context.read<TeacherSubjectsCubit>();
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Container(
            padding: EdgeInsets.all(edge),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                XButton(
                  onTap: () {
                    context.pop();
                  },
                ),
                SizedBox(height: edge*0.5),
                TitleText(
                  text: "add_subject".tr(),
                  fontSize: 24,
                  color: mainBlueColor,
                ),
                SizedBox(height: edge),

                // المرحلة التعليمية - Stage selection
                BottomSheetButton(
                  valueText: cubit.selectedStage?.descriptions
                      ?.getNameByContext(context),
                  hint: "educational_stage_hint".tr(),
                  title: "educational_stage".tr(),
                  sheetBuilder: (context) =>
                      BlocBuilder<TeacherSubjectsCubit, TeacherSubjectsStates>(
                        builder: (context, state2) {
                          return BottomSheetList(
                            value: cubit.selectedStage,
                            list: cubit.stagesList,
                            onChange: (stage) {
                              cubit.selectStage(stage);
                              context.pop();
                            },
                            loading: state2 is LoadingStages,
                            titleHint: "educational_stage_hint".tr(),
                          );
                        },
                      ),
                ),

                SizedBox(height: edge * 0.8),

                // المادة - Track/Subject selection
                BottomSheetButton(
                  valueText: cubit.selectedTrack?.descriptions
                      ?.getNameByContext(context),
                  hint: "subject_hint".tr(),
                  title: "subject".tr(),
                  canOpen: cubit.selectedStage != null,
                  sheetBuilder: (context) =>
                      BlocBuilder<TeacherSubjectsCubit, TeacherSubjectsStates>(
                        builder: (context, state2) {
                          return BottomSheetList(
                            value: cubit.selectedTrack,
                            list: cubit.tracksList,
                            onChange: (track) {
                              cubit.selectTrack(track);
                              context.pop();
                            },
                            loading: state2 is LoadingTracks,
                            titleHint: "subject_hint".tr(),
                          );
                        },
                      ),
                ),

                SizedBox(height: edge * 1.5),

                // Add button
                GoButton(
                  fun: () {
                    if (cubit.selectedStage != null &&
                        cubit.selectedTrack != null) {
                      cubit.addSubject();

                      context.pop();
                    }
                  },
                  titleKey: "add".tr(),
                  enable:
                      cubit.selectedStage != null &&
                      cubit.selectedTrack != null,
                ),

                SizedBox(height: edge),
              ],
            ),
          ),
        );
      },
    );
  }
}
