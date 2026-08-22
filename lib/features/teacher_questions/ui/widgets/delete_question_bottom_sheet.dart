

import 'package:easy_localization/easy_localization.dart';
import 'package:el_moasser_app/features/teacher_questions/data/models/teacher_question_model.dart';
import 'package:el_moasser_app/features/teacher_questions/logic/add_question_cubit.dart';
import 'package:el_moasser_app/features/teacher_questions/logic/add_question_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/dimensions_constants.dart';
import '../../../../core/di/dependency_injection.dart';
import '../../../../core/helpers/extensions.dart';
import '../../../../core/theming/managers/color_manager.dart';
import '../../../../core/theming/widgets/go_button.dart';
import '../../../../core/theming/widgets/subtitle_text.dart';
import '../../../../core/theming/widgets/title_text.dart';
import '../../../../core/theming/widgets/x_button.dart';

/// Shows the delete-confirmation sheet. Returns `true` when the question was
/// actually deleted, so the caller can refresh its list.
Future<bool?> showQuestionBottomSheet(BuildContext context, TeacherQuestionModel question,) {
  return showModalBottomSheet<bool>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => BlocProvider(
      create: (_) => getIt<AddQuestionCubit>(),
      child: _DeleteQuestionBottomSheet(question: question),
    ),
  );
}

class _DeleteQuestionBottomSheet extends StatefulWidget {
  const _DeleteQuestionBottomSheet({required this.question});

  final TeacherQuestionModel question;

  @override
  State<_DeleteQuestionBottomSheet> createState() =>
      _DeleteAccountBottomSheetState();
}

class _DeleteAccountBottomSheetState
    extends State<_DeleteQuestionBottomSheet> {
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddQuestionCubit, AddQuestionState>(
      listener: (context, state) {
        state.maybeWhen(
          success: (_) {
            // Close the confirmation sheet and signal success so the caller
            // (question_card) refreshes the questions list.
            context.pop(true);
          },
          error: (message) {
            context.showErrorToast(message);
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(radius * 1.5),
              topRight: Radius.circular(radius * 1.5),
            ),
            child: Container(
              padding: EdgeInsets.all(edge),
              color: whiteColor,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  XButton(
                    onTap: () => context.pop(),
                    iconColor: mainBlueColor,
                  ),
                  SizedBox(height: edge * 0.4),
                  TitleText(
                    text: "delete_question".tr(),
                    color: mainRedColor,
                    fontSize: 24,
                  ),
                  SizedBox(height: edge * 0.4),
                  SubTitleText(
                    text: "delete_question_hint".tr(),
                    align: TextAlign.start,
                    color: blue800,
                    fontSize: 16,
                  ),
                  SizedBox(height: edge * 1.2),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GoButton(
                          fun: state is LoadingAddQuestionState
                              ? () {}
                              : () {
                            context.read<AddQuestionCubit>().deleteQuestion(
                              id: widget.question.id!,
                            );
                          },
                          titleKey: "delete".tr() ,
                          btColor: mainRedColor,
                          loading: state is LoadingAddQuestionState,
                        ),
                      ),
                      SizedBox(width: edge * 0.4),
                      Expanded(
                        child: GoButton(
                          fun: () => context.pop(),
                          titleKey: "back".tr(),
                          btColor: secBlueColor,
                          textColor: mainBlueColor,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: edge),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}